import React, { useState, useEffect, useRef } from "react";
import { createClient } from "@supabase/supabase-js";
import katex from "katex";
import "katex/dist/katex.min.css";
import "./style.css";

const supabase = import.meta.env.VITE_SUPABASE_URL && import.meta.env.VITE_SUPABASE_ANON_KEY 
  ? createClient(import.meta.env.VITE_SUPABASE_URL, import.meta.env.VITE_SUPABASE_ANON_KEY) 
  : null;

const ACCEPT = "image/jpeg,image/png,application/pdf";
const BUCKET_Q = "academy-question-files";
const validFile = f => f && ["image/jpeg", "image/png", "application/pdf"].includes(f.type) && f.size <= 8 * 1024 * 1024;

const MathText = ({ text = "" }) => {
  const esc = s => String(s).replace(/&/g, "&amp;").replace(/</g, "&lt;").replace(/>/g, "&gt;");
  let h = esc(text)
    .replace(/\$\$([\s\S]+?)\$\$/g, (_, m) => `<span class="math-block">${katex.renderToString(m, { throwOnError: false, displayMode: true })}</span>`)
    .replace(/(?<!\$)\$([^$\n]+)\$(?!\$)/g, (_, m) => katex.renderToString(m, { throwOnError: false }));
  return <div className="math-text" dangerouslySetInnerHTML={{ __html: h }} />;
};

const Icon = ({ children }) => <span className="nav-icon">{children}</span>;

/* ── Default HSC Science Syllabus & Chapter Progress Helpers ───── */
const SYLLABUS_STORAGE_KEY = "msa_syllabus_v1";

const DEFAULT_SYLLABUS = [
  {
    id: "phy-1",
    subject: "পদার্থবিজ্ঞান ১ম পত্র",
    aliases: ["physics 1st paper", "physics 1st"],
    chapters: [
      { name: "ভৌত জগৎ ও পরিমাপ" },
      { name: "ভেক্টর" },
      { name: "গতিবিদ্যা" },
      { name: "নিউটনিয়ান বলবিদ্যা" },
      { name: "কাজ, শক্তি ও ক্ষমতা" },
      { name: "মহাকর্ষ ও অভিকর্ষ" },
      { name: "পদার্থের গাঠনিক ধর্ম" },
      { name: "পর্যায়বৃত্ত গতি" },
      { name: "তরঙ্গ" },
      { name: "আদর্শ গ্যাস ও গ্যাসের গতিতত্ত্ব" }
    ]
  },
  {
    id: "phy-2",
    subject: "পদার্থবিজ্ঞান ২য় পত্র",
    aliases: ["physics 2nd paper", "physics 2nd"],
    chapters: [
      { name: "তাপগতিবিদ্যা" },
      { name: "স্থির তড়িৎ" },
      { name: "চল তড়িৎ" },
      { name: "তড়িৎ প্রবাহের চৌম্বক ক্রিয়া ও চুম্বকত্ব" },
      { name: "তাড়িতচৌম্বক আবেশ ও পরিবর্তী প্রবাহ" },
      { name: "জ্যামিতিক আলোকবিজ্ঞান" },
      { name: "ভৌত আলোকবিজ্ঞান" },
      { name: "আধুনিক পদার্থবিজ্ঞানের সূচনা" },
      { name: "পরমাণুর মডেল এবং নিউক্লিয়ার পদার্থবিজ্ঞান" },
      { name: "সেমিকন্ডাক্টর ও ইলেকট্রনিক্স" },
      { name: "জ্যোতির্বিজ্ঞান" }
    ]
  },
  {
    id: "hm-1",
    subject: "উচ্চতর গণিত ১ম পত্র",
    aliases: ["গণিত ১ম পত্র", "higher math 1st paper", "higher math 1st"],
    chapters: [
      { name: "ম্যাট্রিক্স ও নির্ণায়ক", keywords: ["ম্যাট্রিক্স", "নির্ণায়ক"] },
      { name: "ভেক্টর" },
      { name: "সরলরেখা" },
      { name: "বৃত্ত" },
      { name: "বিন্যাস ও সমাবেশ" },
      { name: "ত্রিকোণমিতিক অনুপাত" },
      { name: "সংযুক্ত কোণের ত্রিকোণমিতিক অনুপাত" },
      { name: "ফাংশন ও ফাংশনের লেখচিত্র" },
      { name: "অন্তরীকরণ" },
      { name: "যোগজীকরণ" }
    ]
  },
  {
    id: "hm-2",
    subject: "উচ্চতর গণিত ২য় পত্র",
    aliases: ["গণিত ২য় পত্র", "higher math 2nd paper", "higher math 2nd"],
    chapters: [
      { name: "বাস্তব সংখ্যা ও অসমতা" },
      { name: "যোগাশ্রয়ী প্রোগ্রাম" },
      { name: "জটিল সংখ্যা" },
      { name: "বহুপদী ও বহুপদী সমীকরণ" },
      { name: "দ্বিপদী বিস্তৃতি" },
      { name: "কনিকস" },
      { name: "বিপরীত ত্রিকোণমিতিক ফাংশন ও ত্রিকোণমিতিক সমীকরণ" },
      { name: "স্থিতিবিদ্যা" },
      { name: "সমতলে বস্তুকণার গতি" },
      { name: "বিস্তার পরিমাপ ও সম্ভাবনা" }
    ]
  },
  {
    id: "chem-1",
    subject: "রসায়ন ১ম পত্র",
    aliases: ["chemistry 1st paper", "chemistry 1st"],
    chapters: [
      { name: "ল্যাবরেটরির নিরাপদ ব্যবহার" },
      { name: "গুণগত রসায়ন" },
      { name: "মৌলের পর্যায়বৃত্ত ধর্ম ও রাসায়নিক বন্ধন" },
      { name: "রাসায়নিক পরিবর্তন" },
      { name: "কর্মমুখী রসায়ন" }
    ]
  },
  {
    id: "chem-2",
    subject: "রসায়ন ২য় পত্র",
    aliases: ["chemistry 2nd paper", "chemistry 2nd"],
    chapters: [
      { name: "পরিবেশ রসায়ন" },
      { name: "জৈব রসায়ন" },
      { name: "পরিমাণগত রসায়ন" },
      { name: "তড়িৎ রসায়ন" },
      { name: "অর্থনৈতিক রসায়ন" }
    ]
  },
  {
    id: "ict",
    subject: "তথ্য ও যোগাযোগ প্রযুক্তি (ICT)",
    aliases: ["ict", "তথ্য ও যোগাযোগ প্রযুক্তি"],
    chapters: [
      { name: "তথ্য ও যোগাযোগ প্রযুক্তি: বিশ্ব ও বাংলাদেশ প্রেক্ষিত" },
      { name: "কমিউনিকেশন সিস্টেমস ও নেটওয়ার্কিং" },
      { name: "সংখ্যা পদ্ধতি ও ডিজিটাল ডিভাইস" },
      { name: "ওয়েব ডিজাইন পরিচিতি এবং HTML" },
      { name: "প্রোগ্রামিং ভাষা" },
      { name: "ডেটাবেজ ম্যানেজমেন্ট সিস্টেম" }
    ]
  }
];

function loadStoredSyllabus() {
  try {
    const raw = localStorage.getItem(SYLLABUS_STORAGE_KEY);
    if (raw) {
      const parsed = JSON.parse(raw);
      if (Array.isArray(parsed) && parsed.length > 0) return parsed;
    }
  } catch {}
  return DEFAULT_SYLLABUS;
}

function normalizeSyllabusText(str) {
  return String(str || "")
    .toLowerCase()
    .replace(/অধ্যায়\s*[০-৯0-9a-zA-Z()]*\s*[:\-–.]*/g, "")
    .replace(/chapter\s*[0-9a-zA-Z()]*\s*[:\-–.]*/gi, "")
    .replace(/\s+/g, " ")
    .trim();
}

function subjectMatchesSyllabus(templateSubject, syllabusItem) {
  const ts = String(templateSubject || "").trim().toLowerCase();
  if (!ts) return false;
  if (ts === syllabusItem.subject.trim().toLowerCase()) return true;
  return (syllabusItem.aliases || []).some(a => ts === a.trim().toLowerCase());
}

function chapterMatchesSyllabus(templateChapter, chapterObj) {
  const tcNorm = normalizeSyllabusText(templateChapter);
  const chNorm = normalizeSyllabusText(chapterObj.name);
  if (!tcNorm || !chNorm) return false;
  if (tcNorm === chNorm || tcNorm.includes(chNorm) || chNorm.includes(tcNorm)) return true;
  if (Array.isArray(chapterObj.keywords)) {
    return chapterObj.keywords.some(kw => {
      const kwNorm = normalizeSyllabusText(kw);
      return kwNorm && tcNorm.includes(kwNorm);
    });
  }
  return false;
}

function buildChapterProgressReport(syllabus, templates, includeArchived) {
  const pool = (templates || []).filter(t => includeArchived || !t.is_archived);
  const usedTemplateIds = new Set();

  const subjects = syllabus.map(sub => {
    const subjectTemplates = pool.filter(t => subjectMatchesSyllabus(t.subject, sub));
    const chapters = (sub.chapters || []).map((ch, idx) => {
      const matched = subjectTemplates.filter(t => chapterMatchesSyllabus(t.chapter_name, ch));
      matched.forEach(t => usedTemplateIds.add(t.id));
      const questionCount = matched.reduce((sum, t) => sum + Number(t.question_count || 0), 0);
      const totalMarks = matched.reduce((sum, t) => sum + Number(t.question_marks || 0), 0);
      return {
        index: idx + 1,
        name: ch.name,
        isExtra: false,
        questionCount,
        totalMarks,
        sets: matched,
        isDone: questionCount > 0
      };
    });

    // Include any templates in this subject that didn't match a predefined chapter
    const extraTemplates = subjectTemplates.filter(t => !usedTemplateIds.has(t.id));
    const extraByChapter = new Map();
    extraTemplates.forEach(t => {
      usedTemplateIds.add(t.id);
      const chName = (t.chapter_name || "অন্যান্য").trim();
      if (!extraByChapter.has(chName)) extraByChapter.set(chName, []);
      extraByChapter.get(chName).push(t);
    });
    for (const [chName, sets] of extraByChapter.entries()) {
      const questionCount = sets.reduce((sum, t) => sum + Number(t.question_count || 0), 0);
      const totalMarks = sets.reduce((sum, t) => sum + Number(t.question_marks || 0), 0);
      chapters.push({
        index: chapters.length + 1,
        name: chName,
        isExtra: true,
        questionCount,
        totalMarks,
        sets,
        isDone: questionCount > 0
      });
    }

    const totalChapters = chapters.length;
    const completedChapters = chapters.filter(c => c.isDone).length;
    const remainingChapters = totalChapters - completedChapters;
    const totalQuestions = chapters.reduce((sum, c) => sum + c.questionCount, 0);
    const totalSets = chapters.reduce((sum, c) => sum + c.sets.length, 0);
    const progressPct = totalChapters > 0 ? Math.round((completedChapters / totalChapters) * 100) : 0;

    return {
      id: sub.id,
      subject: sub.subject,
      inSyllabus: true,
      chapters,
      totalChapters,
      completedChapters,
      remainingChapters,
      totalQuestions,
      totalSets,
      progressPct
    };
  });

  // Collect any templates whose subject is not in the syllabus at all
  const unmatchedTemplates = pool.filter(t => !usedTemplateIds.has(t.id));
  const unmatchedBySubject = new Map();
  unmatchedTemplates.forEach(t => {
    const subj = (t.subject || "অন্যান্য বিষয়").trim();
    if (!unmatchedBySubject.has(subj)) unmatchedBySubject.set(subj, []);
    unmatchedBySubject.get(subj).push(t);
  });

  for (const [subjName, subTemplates] of unmatchedBySubject.entries()) {
    const byChapter = new Map();
    subTemplates.forEach(t => {
      const chName = (t.chapter_name || "অন্যান্য").trim();
      if (!byChapter.has(chName)) byChapter.set(chName, []);
      byChapter.get(chName).push(t);
    });
    const chapters = [];
    let idx = 1;
    for (const [chName, sets] of byChapter.entries()) {
      const questionCount = sets.reduce((sum, t) => sum + Number(t.question_count || 0), 0);
      const totalMarks = sets.reduce((sum, t) => sum + Number(t.question_marks || 0), 0);
      chapters.push({
        index: idx++,
        name: chName,
        isExtra: true,
        questionCount,
        totalMarks,
        sets,
        isDone: questionCount > 0
      });
    }
    const totalChapters = chapters.length;
    const completedChapters = chapters.filter(c => c.isDone).length;
    subjects.push({
      id: `other-${subjName}`,
      subject: subjName,
      inSyllabus: false,
      chapters,
      totalChapters,
      completedChapters,
      remainingChapters: totalChapters - completedChapters,
      totalQuestions: chapters.reduce((sum, c) => sum + c.questionCount, 0),
      totalSets: subTemplates.length,
      progressPct: totalChapters > 0 ? Math.round((completedChapters / totalChapters) * 100) : 0
    });
  }

  const totalSubjects = subjects.length;
  const totalChapters = subjects.reduce((s, sub) => s + sub.totalChapters, 0);
  const completedChapters = subjects.reduce((s, sub) => s + sub.completedChapters, 0);
  const remainingChapters = subjects.reduce((s, sub) => s + sub.remainingChapters, 0);
  const totalQuestions = subjects.reduce((s, sub) => s + sub.totalQuestions, 0);
  const overallPct = totalChapters > 0 ? Math.round((completedChapters / totalChapters) * 100) : 0;

  return {
    subjects,
    summary: {
      totalSubjects,
      totalChapters,
      completedChapters,
      remainingChapters,
      totalQuestions,
      overallPct
    }
  };
}

/* ── Live Examination Timer Component ───────────────────────────── */
function ExamCountdownTimer({ startsAt, durationMinutes, onTimeUp }) {
  const durationMs = Number(durationMinutes || 30) * 60 * 1000;
  const startMs = startsAt ? new Date(startsAt).getTime() : Date.now();
  const endsAt = startMs + durationMs;
  
  const [remaining, setRemaining] = useState(() => Math.max(0, Math.floor((endsAt - Date.now()) / 1000)));
  const timerRef = useRef(null);

  useEffect(() => {
    const tick = () => {
      const left = Math.max(0, Math.floor((endsAt - Date.now()) / 1000));
      setRemaining(left);
      if (left <= 0) {
        clearInterval(timerRef.current);
        onTimeUp && onTimeUp();
      }
    };
    timerRef.current = setInterval(tick, 1000);
    tick();
    return () => clearInterval(timerRef.current);
  }, [endsAt, onTimeUp]);

  const hrs = Math.floor(remaining / 3600);
  const mins = Math.floor((remaining % 3600) / 60);
  const secs = remaining % 60;
  const isWarning = remaining <= 300 && remaining > 0;
  const isDanger = remaining <= 60 && remaining > 0;
  const cls = `countdown-timer${isWarning ? " warning" : ""}${isDanger ? " danger" : ""}`;

  if (remaining <= 0) return <span className="countdown-timer ended">⏰ পরীক্ষার সময় শেষ!</span>;
  return <span className={cls}>⏱ বাকি সময়: {hrs > 0 ? `${hrs}:` : ""}{String(mins).padStart(2, "0")}:{String(secs).padStart(2, "0")}</span>;
}

/* ── Format seconds into readable countdown ────────────────────── */
function formatDurationSec(totalSec) {
  const sec = Math.max(0, Math.floor(totalSec));
  const days = Math.floor(sec / 86400);
  const hrs = Math.floor((sec % 86400) / 3600);
  const mins = Math.floor((sec % 3600) / 60);
  const secs = sec % 60;
  const parts = [];
  if (days > 0) parts.push(`${days}d`);
  if (hrs > 0 || days > 0) parts.push(`${hrs}h`);
  parts.push(`${mins}m`, `${secs}s`);
  return parts.join(" ");
}

/* ── Assigned Exam Card with Live Start & Window Countdowns ─────── */
function AssignedExamCard({ exam, onStart }) {
  const startsMs = exam.starts_at ? new Date(exam.starts_at).getTime() : Date.now();
  const windowHrs = Math.max(1, Number(exam.window_hours || 12));
  const endsMs = startsMs + windowHrs * 60 * 60 * 1000;
  const [nowMs, setNowMs] = useState(() => Date.now());

  useEffect(() => {
    const t = setInterval(() => setNowMs(Date.now()), 1000);
    return () => clearInterval(t);
  }, []);

  const isUpcoming = nowMs < startsMs;
  const isExpired = nowMs >= endsMs;
  const inProgress = exam.attempt_status === "in_progress";
  const canStart = (!isUpcoming && !isExpired) || (!isUpcoming && inProgress);

  let badgeEl;
  if (isUpcoming) {
    const waitSec = Math.ceil((startsMs - nowMs) / 1000);
    badgeEl = (
      <span className="exam-deadline-badge" style={{ background: "#ebf4ff", color: "#1e40af", borderColor: "#bfdbfe" }}>
        ⏳ পরীক্ষা শুরু হতে বাকি: {formatDurationSec(waitSec)}
      </span>
    );
  } else if (isExpired) {
    badgeEl = <span className="exam-deadline-badge urgent">⏰ সময় শেষ (Expired)</span>;
  } else {
    const remSec = Math.max(0, Math.floor((endsMs - nowMs) / 1000));
    const isUrgent = remSec < 7200;
    badgeEl = (
      <span className={`exam-deadline-badge ${isUrgent ? "urgent" : ""}`}>
        ⏳ পরীক্ষায় বসার বাকি: {formatDurationSec(remSec)}
      </span>
    );
  }

  return (
    <article className="modern-exam-card">
      <div>
        <div className="exam-card-header">
          <span className="exam-tag assigned">
            {isUpcoming ? "Upcoming Exam" : isExpired ? "Expired" : "Assigned Exam"}
          </span>
          <span style={{ fontSize: "11px", color: "#64748b" }}>
            শুরু: {new Date(startsMs).toLocaleString("bn-BD", { day: "numeric", month: "short", hour: "2-digit", minute: "2-digit" })}
          </span>
        </div>
        <h3 style={{ margin: "0 0 6px", fontSize: "18px", color: "#1b3256" }}>{exam.title}</h3>
        <p style={{ margin: "0 0 10px", color: "#687a93", fontSize: "13px" }}>{exam.subject}</p>

        {badgeEl}

        <div className="exam-meta-pills">
          <span className="meta-pill">⏱ {exam.duration_minutes} মিনিট</span>
          <span className="meta-pill">🎯 {exam.total_marks} নম্বর</span>
          <span className="meta-pill">🗓 {windowHrs}h উইন্ডো</span>
        </div>
      </div>

      <div style={{ marginTop: "14px" }}>
        <button
          className={`btn full ${canStart ? "primary" : "ghost"}`}
          disabled={!canStart}
          onClick={() => canStart && onStart(exam)}
        >
          {isUpcoming
            ? "⏳ এখনো শুরু হয়নি"
            : isExpired && !inProgress
              ? "⏰ সময় শেষ"
              : inProgress
                ? "পরীক্ষা চালিয়ে যান (Resume) →"
                : "Start Exam →"}
        </button>
      </div>
    </article>
  );
}

/* ── Unified Academy Footer Component ───────────────────────────── */
function AcademyFooter() {
  return (
    <footer className="site-footer">
      <div className="footer-container">
        <div className="footer-top">
          {/* Academy Info */}
          <div className="footer-col brand-col">
            <div className="footer-brand">
              <span className="footer-logo-icon">🎓</span>
              <div>
                <b>MR. SIMPLE ACADEMY</b>
                <small>Online Examination & Assessment Portal</small>
              </div>
            </div>
          </div>

          {/* Teacher Info */}
          <div className="footer-col teacher-col">
            <div className="teacher-card-inner">
              <div className="teacher-header">
                <div className="teacher-avatar">HS</div>
                <div className="teacher-meta">
                  <span className="teacher-tag">👨‍🏫 Instructor</span>
                  <h3 className="teacher-title">Hasnat Sajib</h3>
                  <p className="teacher-degree">Undergraduate Student</p>
                  <p className="teacher-degree">Dept. of Computer Science & Engineering</p>
                  <p className="teacher-institute">Sylhet Engineering College</p>
                </div>
              </div>
              <div className="teacher-contact-row">
                <a href="tel:01897410417" className="contact-btn phone">
                  📞 <span>01897410417</span>
                </a>
                <a 
                  href="https://wa.me/8801897410417" 
                  target="_blank" 
                  rel="noreferrer" 
                  className="contact-btn whatsapp"
                >
                  💬 <span>WhatsApp Message</span>
                </a>
              </div>
            </div>
          </div>
        </div>

        <div className="footer-bottom">
          <p>© {new Date().getFullYear()} <b>Mr. Simple Academy</b> · Hasnat Sajib</p>
        </div>
      </div>
    </footer>
  );
}

function App() {
  // Auth & General States
  const [studentCode, setStudentCode] = useState("");
  const [code, setCode] = useState(() => localStorage.getItem("msa_saved_code") || "");
  const [rememberCode, setRememberCode] = useState(true);
  const [student, setStudent] = useState(null);
  const [admin, setAdmin] = useState(false);
  const [adminMode, setAdminMode] = useState(false);
  const [email, setEmail] = useState(() => localStorage.getItem("msa_admin_email") || "");
  const [password, setPassword] = useState("");
  const [busy, setBusy] = useState(false);
  const [error, setError] = useState("");
  const [notice, setNotice] = useState("");

  // Student Portal Navigation & Data
  const [studentTab, setStudentTab] = useState("assigned"); // 'assigned' | 'submitting' | 'results' | 'tuition'
  const [submittingExams, setSubmittingExams] = useState([]);
  const [results, setResults] = useState([]);
  const [tuitionSessions, setTuitionSessions] = useState([]);
  const [tuitionMonth, setTuitionMonth] = useState(() => new Date().toISOString().slice(0, 7));
  const [activeExam, setActiveExam] = useState(null);
  const [examQuestions, setExamQuestions] = useState([]);
  const [answers, setAnswers] = useState({});
  const [questionUrls, setQuestionUrls] = useState({});
  const [uploadingQuestionId, setUploadingQuestionId] = useState(null);
  const [uploadedAnswerNames, setUploadedAnswerNames] = useState({});

  // Admin Navigation & Main Collections
  const [page, setPage] = useState("overview");
  const [mobileMenuOpen, setMobileMenuOpen] = useState(false);
  const [students, setStudents] = useState([]);
  const [templates, setTemplates] = useState([]);
  const [scheduled, setScheduled] = useState([]);
  const [attempts, setAttempts] = useState([]);
  const [adminTuitionSessions, setAdminTuitionSessions] = useState([]);
  const [tuitionAttendanceDate, setTuitionAttendanceDate] = useState(() => new Date().toISOString().slice(0, 10));
  const [tuitionAttendanceTopic, setTuitionAttendanceTopic] = useState("");
  const [tuitionSelectedIds, setTuitionSelectedIds] = useState([]);
  const [tuitionSaving, setTuitionSaving] = useState(false);
  const [tuitionMonthFilter, setTuitionMonthFilter] = useState(() => new Date().toISOString().slice(0, 7));
  const [tuitionStudentFilter, setTuitionStudentFilter] = useState("");

  // Tuition Payments (Fee Tracker) States
  const [adminPayments, setAdminPayments] = useState([]);
  const [paymentForm, setPaymentForm] = useState({
    student_id: "",
    amount: "",
    payment_month: new Date().toISOString().slice(0, 7),
    paid_date: new Date().toISOString().slice(0, 10),
    payment_method: "Cash",
    note: ""
  });
  const [paymentMonthFilter, setPaymentMonthFilter] = useState(() => new Date().toISOString().slice(0, 7));
  const [paymentStudentFilter, setPaymentStudentFilter] = useState("");

  // Admin Practice Access Control States
  const [practiceAccessList, setPracticeAccessList] = useState([]);
  const [practiceStudentId, setPracticeStudentId] = useState("");
  const [practiceSelectedTemplateIds, setPracticeSelectedTemplateIds] = useState([]);
  const [practiceSubjectFilter, setPracticeSubjectFilter] = useState("");
  const [practiceChapterFilter, setPracticeChapterFilter] = useState("");
  const [practiceSaving, setPracticeSaving] = useState(false);

  // Student Practice MCQ States
  const [practiceSets, setPracticeSets] = useState([]);
  const [practiceFilterSubject, setPracticeFilterSubject] = useState("");
  const [practiceActiveSet, setPracticeActiveSet] = useState(null);
  const [practiceAnswers, setPracticeAnswers] = useState({});
  const [practiceLoading, setPracticeLoading] = useState(false);

  // Question Bank States
  const [template, setTemplate] = useState({ title: "", subject: "", chapter_name: "", description: "", total_marks: 10 });
  const [activeTemplate, setActiveTemplate] = useState(null);
  const [templateQuestions, setTemplateQuestions] = useState([]);
  const [editingTemplate, setEditingTemplate] = useState(null);
  const [editingQuestion, setEditingQuestion] = useState(null);
  const [question, setQuestion] = useState({ text: "", type: "mcq", marks: 1, options: ["", "", "", ""], correct: "", file: null, explanation: "" });
  const [templateSearch, setTemplateSearch] = useState("");
  // Answer Review & Explanation States
  const [reviewingAttempt, setReviewingAttempt] = useState(null);
  const [reviewData, setReviewData] = useState(null);
  const [reviewLoading, setReviewLoading] = useState(false);
  const [templateSubjectFilter, setTemplateSubjectFilter] = useState("");
  const [templateChapterFilter, setTemplateChapterFilter] = useState("");
  const [showArchivedTemplates, setShowArchivedTemplates] = useState(false);
  const [templateFileUrls, setTemplateFileUrls] = useState({});

  // Chapter Progress & Syllabus Tracker States
  const [syllabus, setSyllabus] = useState(() => loadStoredSyllabus());
  const [trackerSearch, setTrackerSearch] = useState("");
  const [trackerSubjectFilter, setTrackerSubjectFilter] = useState("");
  const [trackerStatusFilter, setTrackerStatusFilter] = useState("all"); // 'all' | 'completed' | 'remaining'
  const [trackerIncludeArchived, setTrackerIncludeArchived] = useState(false);
  const [trackerCollapsedSubjects, setTrackerCollapsedSubjects] = useState({});
  const [showSyllabusModal, setShowSyllabusModal] = useState(false);
  const [syllabusFormSubject, setSyllabusFormSubject] = useState("");
  const [syllabusFormChapters, setSyllabusFormChapters] = useState("");

  function updateSyllabus(next) {
    setSyllabus(next);
    try {
      localStorage.setItem(SYLLABUS_STORAGE_KEY, JSON.stringify(next));
    } catch {}
  }

  function handleSaveSyllabusEntry(e) {
    e.preventDefault();
    const subjName = syllabusFormSubject.trim();
    const chLines = syllabusFormChapters
      .split(/\n|,/)
      .map(s => s.trim())
      .filter(Boolean);
    if (!subjName || chLines.length === 0) return;

    const existingIdx = syllabus.findIndex(s => s.subject.trim().toLowerCase() === subjName.toLowerCase());
    let next;
    if (existingIdx >= 0) {
      next = syllabus.map((s, idx) => {
        if (idx !== existingIdx) return s;
        const existingNames = new Set(s.chapters.map(c => c.name.trim().toLowerCase()));
        const added = chLines.filter(c => !existingNames.has(c.toLowerCase())).map(name => ({ name }));
        return { ...s, chapters: [...s.chapters, ...added] };
      });
    } else {
      next = [
        ...syllabus,
        {
          id: `custom-${Date.now()}`,
          subject: subjName,
          aliases: [],
          chapters: chLines.map(name => ({ name }))
        }
      ];
    }
    updateSyllabus(next);
    setSyllabusFormSubject("");
    setSyllabusFormChapters("");
    setShowSyllabusModal(false);
    notify("সিলেবাসে বিষয় ও অধ্যায় যুক্ত হয়েছে।");
  }

  function removeSyllabusSubject(subId) {
    if (!confirm("এই বিষয়টি সিলেবাস ট্র্যাকার থেকে সরাতে চান? (প্রশ্ন ব্যাংকের সেট ডিলিট হবে না)")) return;
    updateSyllabus(syllabus.filter(s => s.id !== subId));
  }

  function removeSyllabusChapter(subId, chapterName) {
    updateSyllabus(
      syllabus.map(s =>
        s.id === subId ? { ...s, chapters: s.chapters.filter(c => c.name !== chapterName) } : s
      )
    );
  }

  function resetDefaultSyllabus() {
    if (!confirm("ডিফল্ট HSC বিজ্ঞান সিলেবাস পুনরুদ্ধার করতে চান?")) return;
    updateSyllabus(DEFAULT_SYLLABUS);
    notify("ডিফল্ট সিলেবাস পুনরুদ্ধার হয়েছে।");
  }

  // Question Paper PDF States
  const [paperHeading, setPaperHeading] = useState("MR. SIMPLE ACADEMY");
  const [paperSubHeading, setPaperSubHeading] = useState("অফলাইন মডেল টেস্ট");
  const [paperDuration, setPaperDuration] = useState("৫০ মিনিট");
  const [paperDate, setPaperDate] = useState(() => new Date().toLocaleDateString("bn-BD"));
  const [paperSubject, setPaperSubject] = useState("");
  const [paperChapter, setPaperChapter] = useState("");
  const [paperTemplateId, setPaperTemplateId] = useState("");
  const [paperQuestions, setPaperQuestions] = useState([]);
  const [paperLoading, setPaperLoading] = useState(false);
  const [paperShowAnswers, setPaperShowAnswers] = useState(false);
  const [paperColumns, setPaperColumns] = useState(2);

  // Exam Scheduling States
  const [schedule, setSchedule] = useState({ template_id: "", starts_at: "", duration: 30, window_hours: 12, student_ids: [] });
  const [scheduleSubjectFilter, setScheduleSubjectFilter] = useState("");
  const [scheduleChapterFilter, setScheduleChapterFilter] = useState("");
  const [scheduleStudentSearch, setScheduleStudentSearch] = useState("");
  const [scheduleClassFilter, setScheduleClassFilter] = useState("");

  // Scheduled Exams States
  const [scheduledSearch, setScheduledSearch] = useState("");
  const [scheduledStatusFilter, setScheduledStatusFilter] = useState("all"); // 'all' | 'upcoming' | 'past'

  // Student Management States
  const [newStudent, setNewStudent] = useState({ name: "", class_name: "", roll_no: "", access_code: "" });
  const [studentSearch, setStudentSearch] = useState("");
  const [studentClassFilter, setStudentClassFilter] = useState("");
  const [editingStudent, setEditingStudent] = useState(null);
  const [resetCodeModal, setResetCodeModal] = useState(null); // { id, name, newCode: "" }
  const [lastCreatedCode, setLastCreatedCode] = useState(null); // { name, code }

  // Submissions & Grading States
  const [submissionTab, setSubmissionTab] = useState("pending"); // 'pending' | 'graded' | 'all'
  const [submissionSearch, setSubmissionSearch] = useState("");
  const [submissionExamFilter, setSubmissionExamFilter] = useState("");
  const [grading, setGrading] = useState(null);
  const [gradingMarks, setGradingMarks] = useState({});
  const [feedback, setFeedback] = useState("");
  const [answerUrls, setAnswerUrls] = useState({});
  const [previewImage, setPreviewImage] = useState(null);

  // Helper RPC
  const rpc = async (name, args = {}) => {
    const { data, error } = await supabase.rpc(name, args);
    if (error) {
      if (error.message && error.message.includes("does not exist")) {
        throw new Error(`এই ফিচারটি কার্যকর করতে Supabase SQL Editor-এ v1.6 migration ফাইলটি রান করতে হবে (${name})।`);
      }
      throw error;
    }
    return data;
  };

  const fileAction = async body => {
    const { data, error } = await supabase.functions.invoke("academy-file-access", { body });
    if (error) throw error;
    if (data?.error) throw Error(data.error);
    return data;
  };

  const notify = s => {
    setNotice(s);
    setTimeout(() => setNotice(""), 4500);
  };

  const copyToClipboard = async (text, label = "Code") => {
    try {
      await navigator.clipboard.writeText(text);
      notify(`${label} কপি করা হয়েছে: ${text}`);
    } catch {
      notify(`কপি করুন: ${text}`);
    }
  };

  const generateAccessCode = (prefix = "MSA") => {
    const rand = Math.floor(100000 + Math.random() * 900000);
    return `${prefix}-${rand}`;
  };

  // ── Restore Admin Session on Page Load ──
  useEffect(() => {
    if (!supabase) return;
    let active = true;
    (async () => {
      try {
        const { data: { session } } = await supabase.auth.getSession();
        if (session && active) {
          const isAdm = await rpc("is_academy_admin").catch(() => false);
          if (isAdm && active) {
            setAdmin(true);
            await loadAdmin();
          }
        }
      } catch {}
    })();
    return () => { active = false; };
  }, []);

  // Sync checked students when selected attendance date or sessions change
  useEffect(() => {
    const markedForDate = adminTuitionSessions
      .filter(ts => ts.session_date === tuitionAttendanceDate)
      .map(ts => ts.student_id);
    setTuitionSelectedIds(markedForDate);
  }, [tuitionAttendanceDate, adminTuitionSessions]);

  // ── Authentication Handlers ──
  async function studentLogin(e) {
    e.preventDefault();
    setError("");
    setBusy(true);
    try {
      const cleanCode = code.trim();
      const d = await rpc("student_portal_login", { p_code: cleanCode });
      if (!d?.success) throw Error("প্রবেশ কোড সঠিক নয় বা নিষ্ক্রিয়");
      if (rememberCode) {
        localStorage.setItem("msa_saved_code", cleanCode);
      } else {
        localStorage.removeItem("msa_saved_code");
      }
      setStudent({ ...d.student, exams: d.exams || [] });
      setSubmittingExams(d.submitting_exams || []);
      setStudentCode(cleanCode);
      const [resList, tsList, prList] = await Promise.all([
        rpc("student_my_results", { p_code: cleanCode }),
        rpc("student_my_tuition_sessions", { p_code: cleanCode }).catch(() => []),
        rpc("student_list_practice_sets", { p_code: cleanCode }).catch(() => [])
      ]);
      setResults(resList || []);
      setTuitionSessions(tsList || []);
      setPracticeSets(prList || []);
      setPracticeActiveSet(null);
      setPracticeAnswers({});
      if (!rememberCode) setCode("");
    } catch (x) {
      setError(x.message);
    } finally {
      setBusy(false);
    }
  }

  async function adminLogin(e) {
    e.preventDefault();
    setError("");
    setBusy(true);
    try {
      const { error } = await supabase.auth.signInWithPassword({ email, password });
      if (error) throw error;
      if (!(await rpc("is_academy_admin"))) throw Error("Admin অনুমতি নেই");
      localStorage.setItem("msa_admin_email", email.trim());
      setAdmin(true);
      await loadAdmin();
    } catch (x) {
      setError(x.message);
      await supabase.auth.signOut();
    } finally {
      setBusy(false);
    }
  }

  async function loadAdmin() {
    try {
      const [s, t, e, a, ts, tp, pa] = await Promise.all([
        rpc("admin_list_students"),
        rpc("admin_list_templates"),
        rpc("admin_list_exams"),
        rpc("admin_list_attempts"),
        rpc("admin_list_tuition_sessions").catch(() => []),
        rpc("admin_list_tuition_payments").catch(() => []),
        rpc("admin_list_practice_access").catch(() => [])
      ]);
      setStudents(s || []);
      setTemplates(t || []);
      setScheduled(e || []);
      setAttempts(a || []);
      setAdminTuitionSessions(ts || []);
      setAdminPayments(tp || []);
      setPracticeAccessList(pa || []);
    } catch (x) {
      setError(x.message);
    }
  }

  async function logout() {
    if (admin) await supabase.auth.signOut();
    setAdmin(false);
    setStudent(null);
    setActiveExam(null);
    setPage("overview");
    setError("");
    setCode(localStorage.getItem("msa_saved_code") || "");
  }

  // ── Student Portal Actions ──
  async function refreshStudentDashboard() {
    try {
      const d = await rpc("student_portal_login", { p_code: studentCode });
      if (d?.success) {
        setStudent({ ...d.student, exams: d.exams || [] });
        setSubmittingExams(d.submitting_exams || []);
      }
      const [resList, tsList, prList] = await Promise.all([
        rpc("student_my_results", { p_code: studentCode }),
        rpc("student_my_tuition_sessions", { p_code: studentCode }).catch(() => []),
        rpc("student_list_practice_sets", { p_code: studentCode }).catch(() => [])
      ]);
      setResults(resList || []);
      setTuitionSessions(tsList || []);
      setPracticeSets(prList || []);
    } catch {}
  }

  // ── Admin: Practice MCQ Access Control Handlers ──
  function selectPracticeStudent(sid) {
    setPracticeStudentId(sid);
    if (!sid) {
      setPracticeSelectedTemplateIds([]);
      return;
    }
    const assigned = practiceAccessList.filter(x => x.student_id === sid).map(x => x.template_id);
    setPracticeSelectedTemplateIds(assigned);
  }

  function togglePracticeTemplate(tid) {
    setPracticeSelectedTemplateIds(prev =>
      prev.includes(tid) ? prev.filter(id => id !== tid) : [...prev, tid]
    );
  }

  async function saveStudentPracticeAccess() {
    if (!practiceStudentId) return;
    setPracticeSaving(true);
    setError("");
    try {
      await rpc("admin_set_student_practice_access", {
        p_student_id: practiceStudentId,
        p_template_ids: practiceSelectedTemplateIds
      });
      await loadAdmin();
      notify("শিক্ষার্থীর Practice MCQ অনুমতি সংরক্ষণ করা হয়েছে!");
    } catch (x) {
      setError(x.message);
    } finally {
      setPracticeSaving(false);
    }
  }

  async function bulkGrantPracticeToAll(templateIds) {
    if (!students.length || !templateIds.length) return;
    setPracticeSaving(true);
    setError("");
    try {
      await rpc("admin_bulk_grant_practice_access", {
        p_student_ids: students.map(s => s.id),
        p_template_ids: templateIds
      });
      await loadAdmin();
      if (practiceStudentId) {
        setPracticeSelectedTemplateIds(prev => [...new Set([...prev, ...templateIds])]);
      }
      notify(`সকল শিক্ষার্থীকে (${students.length} জন) প্র্যাকটিস অনুমতি দেওয়া হয়েছে!`);
    } catch (x) {
      setError(x.message);
    } finally {
      setPracticeSaving(false);
    }
  }

  // ── Student: Practice MCQ Runner Handlers ──
  async function startPracticeSet(templateId) {
    setPracticeLoading(true);
    setError("");
    try {
      const d = await rpc("student_get_practice_questions", {
        p_code: studentCode,
        p_template_id: templateId
      });
      if (!d?.success) throw Error("প্রশ্ন লোড করা যায়নি");
      setPracticeActiveSet({ template: d.template, questions: d.questions || [] });
      setPracticeAnswers({});
    } catch (x) {
      setError(x.message);
    } finally {
      setPracticeLoading(false);
    }
  }

  // ── Admin: Tuition Tracker Handlers ──
  function toggleTuitionStudent(studentId) {
    setTuitionSelectedIds(prev =>
      prev.includes(studentId) ? prev.filter(id => id !== studentId) : [...prev, studentId]
    );
  }

  async function saveDateAttendance(e) {
    e.preventDefault();
    if (!tuitionAttendanceDate) {
      setError("তারিখ নির্বাচন করুন।");
      return;
    }
    setTuitionSaving(true);
    setError("");
    try {
      const existingForDate = adminTuitionSessions.filter(ts => ts.session_date === tuitionAttendanceDate);
      const existingMap = new Map(existingForDate.map(ts => [ts.student_id, ts]));
      const topicClean = tuitionAttendanceTopic.trim();

      const toAdd = tuitionSelectedIds.filter(id => !existingMap.has(id) || topicClean !== "");
      const toRemove = existingForDate.filter(ts => !tuitionSelectedIds.includes(ts.student_id));

      await Promise.all([
        ...toAdd.map(studentId =>
          rpc("admin_add_tuition_session", {
            p_student_id: studentId,
            p_session_date: tuitionAttendanceDate,
            p_topic: topicClean || existingMap.get(studentId)?.topic || ""
          })
        ),
        ...toRemove.map(ts =>
          rpc("admin_delete_tuition_session", { p_session_id: ts.id })
        )
      ]);

      setTuitionAttendanceTopic("");
      await loadAdmin();
      notify(`${tuitionAttendanceDate} তারিখের হাজিরা সেভ হয়েছে (${tuitionSelectedIds.length} জন শিক্ষার্থী)।`);
    } catch (x) {
      setError(x.message);
    } finally {
      setTuitionSaving(false);
    }
  }

  async function quickMarkToday(studentId, studentName) {
    try {
      const today = new Date().toISOString().slice(0, 10);
      await rpc("admin_add_tuition_session", {
        p_student_id: studentId,
        p_session_date: today,
        p_topic: ""
      });
      await loadAdmin();
      notify(`${studentName}-এর আজকের (${today}) ক্লাস রেকর্ড হয়েছে!`);
    } catch (x) {
      setError(x.message);
    }
  }

  async function deleteTuitionSession(sessionId) {
    if (!confirm("এই ক্লাসের তারিখটি মুছে ফেলতে চান?")) return;
    try {
      await rpc("admin_delete_tuition_session", { p_session_id: sessionId });
      await loadAdmin();
      notify("ক্লাস রেকর্ড মুছে ফেলা হয়েছে।");
    } catch (x) {
      setError(x.message);
    }
  }

  async function updateStudentMonthlyTarget(studentId, target) {
    try {
      const val = Number(target);
      if (!val || val < 1 || val > 31) throw Error("মাসিক টার্গেট ১ থেকে ৩১ দিনের মধ্যে হতে হবে।");
      await rpc("admin_set_student_tuition_target", { p_student_id: studentId, p_monthly_target: val });
      await loadAdmin();
      notify(`মাসিক ক্লাস টার্গেট ${val} দিন সেভ হয়েছে!`);
    } catch (x) {
      setError(x.message);
    }
  }

  // ── Admin: Tuition Fee / Payment Handlers ──
  async function addTuitionPayment(e) {
    e.preventDefault();
    setError("");
    try {
      const amt = Number(paymentForm.amount);
      if (!paymentForm.student_id || !amt || amt <= 0 || !paymentForm.payment_month) {
        throw Error("শিক্ষার্থী, সঠিক টাকার পরিমাণ ও মাস নির্বাচন করুন।");
      }
      await rpc("admin_add_tuition_payment", {
        p_student_id: paymentForm.student_id,
        p_amount: amt,
        p_payment_month: paymentForm.payment_month,
        p_paid_date: paymentForm.paid_date || new Date().toISOString().slice(0, 10),
        p_payment_method: paymentForm.payment_method || "Cash",
        p_note: paymentForm.note || ""
      });
      setPaymentForm(prev => ({ ...prev, amount: "", note: "" }));
      await loadAdmin();
      notify(`৳${amt.toLocaleString("en-US")} বেতন সফলভাবে রেকর্ড হয়েছে!`);
    } catch (x) {
      setError(x.message);
    }
  }

  async function deleteTuitionPayment(paymentId) {
    if (!confirm("এই পেমেন্ট রেকর্ডটি মুছে ফেলতে চান?")) return;
    try {
      const { error: delErr } = await supabase.from("tuition_payments").delete().eq("id", paymentId);
      if (delErr) throw delErr;
      await loadAdmin();
      notify("পেমেন্ট রেকর্ড মুছে ফেলা হয়েছে।");
    } catch (x) {
      setError(x.message);
    }
  }

  async function startExam(exam) {
    try {
      const d = await rpc("student_start_exam", { p_code: studentCode, p_exam_id: exam.id });
      setActiveExam(d.exam);
      setExamQuestions(d.questions || []);
      setAnswers(d.answers || {});
      const urls = {};
      for (const q of d.questions || []) {
        for (const f of q.files || []) {
          try {
            urls[f.id] = (await fileAction({ action: "question-url", exam_id: exam.id, question_id: q.id, file_id: f.id })).signed_url;
          } catch {}
        }
      }
      setQuestionUrls(urls);
      setUploadedAnswerNames({});
    } catch (x) {
      setError(x.message);
    }
  }

  async function uploadAnswer(qid, file) {
    if (!validFile(file)) throw Error("JPG, PNG অথবা PDF; সর্বোচ্চ ৮ MB।");
    setUploadingQuestionId(qid);
    try {
      const plan = await fileAction({ action: "create-answer-upload", exam_id: activeExam.id, question_id: qid, file_name: file.name, mime_type: file.type, student_code: studentCode });
      const up = await fetch(plan.upload_url, { method: "PUT", headers: { "Content-Type": file.type }, body: file });
      if (!up.ok) throw Error("Upload failed");
      await fileAction({ action: "confirm-answer-upload", exam_id: activeExam.id, question_id: qid, storage_path: plan.storage_path, file_name: file.name, mime_type: file.type, student_code: studentCode });
      setUploadedAnswerNames(prev => ({ ...prev, [qid]: [...(prev[qid] || []), file.name] }));
    } finally {
      setUploadingQuestionId(null);
    }
  }

  async function submitExam() {
    if (!confirm("পরীক্ষা জমা দিতে চাও? নিশ্চিত করো সব উত্তর দেওয়া হয়েছে।")) return;
    try {
      const res = await rpc("student_submit_exam", { p_code: studentCode, p_exam_id: activeExam.id, p_answers: answers });
      setActiveExam(null);
      await refreshStudentDashboard();
      if (res?.is_auto_graded) {
        setStudentTab("results");
        notify(`পরীক্ষা জমা হয়েছে! MCQ স্কোর: ${res.mcq_score}/${res.mcq_total}। অটোমেটিক ফলাফল ও উত্তরমালা প্রকাশিত হয়েছে।`);
      } else {
        setStudentTab("submitting");
        notify("পরীক্ষা সফলভাবে জমা হয়েছে! শিক্ষক লিখিত খাতা মূল্যায়ন করার পর ফলাফল দেখতে পাবে।");
      }
    } catch (x) {
      setError(x.message);
    }
  }

  async function openReview(attemptId) {
    setReviewLoading(true);
    setReviewingAttempt(attemptId);
    try {
      const data = await rpc("student_review_answers", { p_code: studentCode, p_attempt_id: attemptId });
      setReviewData(data);
    } catch (x) {
      setError(x.message || "উত্তরমালার তথ্য লোড করা যায়নি।");
      setReviewingAttempt(null);
    } finally {
      setReviewLoading(false);
    }
  }

  async function retakeExam(result) {
    if (!confirm(`"${result.exam_title}" পরীক্ষাটি আবার দিতে চাও?`)) return;
    try {
      await rpc("student_retake_exam", { p_code: studentCode, p_attempt_id: result.attempt_id });
      await refreshStudentDashboard();
      setStudentTab("assigned");
      notify("নতুন Retake Exam বরাদ্দ হয়েছে। Assigned Exams থেকে পরীক্ষা শুরু করো।");
    } catch (x) {
      setError(x.message);
    }
  }

  // ── Admin: Question Bank Handlers ──
  async function createTemplate(e) {
    e.preventDefault();
    try {
      const d = await rpc("admin_create_chapter_template", {
        p_title: template.title,
        p_subject: template.subject,
        p_chapter_name: template.chapter_name,
        p_description: template.description,
        p_total_marks: Number(template.total_marks)
      });
      setTemplate({ title: "", subject: "", chapter_name: "", description: "", total_marks: 10 });
      await loadAdmin();
      await openTemplate(d.id, {
        id: d.id,
        title: template.title,
        subject: template.subject,
        chapter_name: template.chapter_name,
        description: template.description,
        total_marks: Number(template.total_marks)
      });
      setPage("question-bank");
      notify("Chapter-wise Question Set তৈরি হয়েছে। এখন প্রশ্ন যোগ করো।");
    } catch (x) {
      setError(x.message);
    }
  }

  async function openTemplate(id, templateData = null) {
    setActiveTemplate(id);
    const t = templateData || templates.find(x => x.id === id);
    if (t) {
      setEditingTemplate({
        id: t.id,
        title: t.title,
        subject: t.subject,
        chapter_name: t.chapter_name || "অন্যান্য",
        description: t.description || "",
        total_marks: t.total_marks
      });
    }
    setEditingQuestion(null);
    setQuestion({ text: "", type: "mcq", marks: 1, options: ["", "", "", ""], correct: "", file: null, explanation: "" });
    try {
      const qs = await rpc("admin_list_template_questions", { p_template_id: id });
      setTemplateQuestions(qs || []);
      const urls = {};
      for (const q of qs || []) {
        for (const f of q.files || []) {
          try {
            urls[f.id] = (await fileAction({ action: "admin-template-question-url", file_id: f.id })).signed_url;
          } catch {}
        }
      }
      setTemplateFileUrls(urls);
    } catch (x) {
      setError(x.message);
    }
  }

  async function updateTemplate(e) {
    e.preventDefault();
    if (!editingTemplate) return;
    try {
      await rpc("admin_update_template", {
        p_template_id: editingTemplate.id,
        p_title: editingTemplate.title,
        p_subject: editingTemplate.subject,
        p_chapter_name: editingTemplate.chapter_name,
        p_description: editingTemplate.description,
        p_total_marks: Number(editingTemplate.total_marks)
      });
      await loadAdmin();
      notify("Question Set-এর তথ্য আপডেট হয়েছে।");
    } catch (x) {
      setError(x.message);
    }
  }

  async function setTemplateArchived(t) {
    const next = !t.is_archived;
    if (!confirm(next ? "এই Question Set Archive করতে চাও?" : "এই Question Set আবার Active করতে চাও?")) return;
    try {
      await rpc("admin_set_template_archived", { p_template_id: t.id, p_is_archived: next });
      await loadAdmin();
      if (activeTemplate === t.id && next) {
        setActiveTemplate(null);
        setEditingTemplate(null);
        setTemplateQuestions([]);
      }
      notify(next ? "Question Set Archive হয়েছে।" : "Question Set আবার Active হয়েছে।");
    } catch (x) {
      setError(x.message);
    }
  }

  async function deleteTemplate(t) {
    if (!confirm(`"${t.title}" প্রশ্ন সেটটি স্থায়ীভাবে মুছে ফেলতে চান? এটি আর ফিরিয়ে আনা যাবে না।`)) return;
    try {
      await rpc("admin_delete_template", { p_template_id: t.id });
      if (activeTemplate === t.id) {
        setActiveTemplate(null);
        setEditingTemplate(null);
        setTemplateQuestions([]);
      }
      await loadAdmin();
      notify("Question Set মুছে ফেলা হয়েছে।");
    } catch (x) {
      setError(x.message);
    }
  }

  async function saveTemplateQuestion(e) {
    e.preventDefault();
    try {
      const options = question.type === "mcq" ? question.options.map(x => x.trim()).filter(Boolean) : [];
      if (question.type === "mcq" && (options.length < 2 || !options.includes(question.correct))) {
        throw Error("কমপক্ষে ২টি Option এবং সঠিক উত্তর নির্বাচন করো।");
      }
      let d;
      if (editingQuestion) {
        try {
          await rpc("admin_update_template_question", {
            p_question_id: editingQuestion,
            p_question_text: question.text,
            p_question_type: question.type,
            p_options: options,
            p_correct_answer: question.type === "mcq" ? question.correct : null,
            p_marks: Number(question.marks),
            p_explanation: question.explanation || ""
          });
        } catch {
          await rpc("admin_update_template_question", {
            p_question_id: editingQuestion,
            p_question_text: question.text,
            p_question_type: question.type,
            p_options: options,
            p_correct_answer: question.type === "mcq" ? question.correct : null,
            p_marks: Number(question.marks)
          });
        }
        d = { id: editingQuestion };
      } else {
        try {
          d = await rpc("admin_add_template_question", {
            p_template_id: activeTemplate,
            p_question_text: question.text,
            p_question_type: question.type,
            p_options: options,
            p_correct_answer: question.type === "mcq" ? question.correct : null,
            p_marks: Number(question.marks),
            p_explanation: question.explanation || ""
          });
        } catch {
          d = await rpc("admin_add_template_question", {
            p_template_id: activeTemplate,
            p_question_text: question.text,
            p_question_type: question.type,
            p_options: options,
            p_correct_answer: question.type === "mcq" ? question.correct : null,
            p_marks: Number(question.marks)
          });
        }
      }
      if (question.file) {
        if (!validFile(question.file)) throw Error("JPG, PNG অথবা PDF; সর্বোচ্চ ৮ MB।");
        const path = `templates/${activeTemplate}/${d.id}/${crypto.randomUUID()}-${question.file.name.replace(/[^a-zA-Z0-9._-]/g, "_")}`;
        const up = await supabase.storage.from(BUCKET_Q).upload(path, question.file, { contentType: question.file.type });
        if (up.error) throw up.error;
        await rpc("admin_attach_template_question_file", {
          p_question_id: d.id,
          p_storage_path: path,
          p_file_name: question.file.name,
          p_mime_type: question.file.type
        });
      }
      setEditingQuestion(null);
      setQuestion({ text: "", type: "mcq", marks: 1, options: ["", "", "", ""], correct: "", file: null, explanation: "" });
      await openTemplate(activeTemplate);
      await loadAdmin();
      notify(editingQuestion ? "প্রশ্ন আপডেট হয়েছে।" : "নতুন প্রশ্ন সংরক্ষণ হয়েছে।");
    } catch (x) {
      setError(x.message);
    }
  }

  function beginEditQuestion(q) {
    setEditingQuestion(q.id);
    setQuestion({
      text: q.question_text,
      type: q.question_type,
      marks: q.marks,
      options: q.options || ["", "", "", ""],
      correct: q.correct_answer || "",
      file: null,
      explanation: q.explanation || ""
    });
  }

  async function deleteTemplateQuestion(q) {
    if (!confirm("এই প্রশ্নটি স্থায়ীভাবে Delete করতে চাও?")) return;
    try {
      const paths = (q.files || []).map(f => f.storage_path).filter(Boolean);
      if (paths.length) {
        const rm = await supabase.storage.from(BUCKET_Q).remove(paths);
        if (rm.error) throw rm.error;
      }
      await rpc("admin_delete_template_question", { p_question_id: q.id });
      await openTemplate(activeTemplate);
      await loadAdmin();
      notify("প্রশ্ন Delete হয়েছে।");
    } catch (x) {
      setError(x.message);
    }
  }

  // ── Admin: Backup Question Bank Handler ──
  async function downloadQuestionBankBackup() {
    setBusy(true);
    setError("");
    try {
      const fullBackup = await Promise.all(
        templates.map(async t => {
          const qs = await rpc("admin_list_template_questions", { p_template_id: t.id }).catch(() => []);
          return {
            title: t.title,
            subject: t.subject,
            chapter_name: t.chapter_name,
            total_marks: t.total_marks,
            description: t.description,
            is_archived: t.is_archived,
            questions: (qs || []).map(q => ({
              question_text: q.question_text,
              question_type: q.question_type,
              options: q.options,
              correct_answer: q.correct_answer,
              marks: q.marks,
              explanation: q.explanation
            }))
          };
        })
      );
      const blob = new Blob([JSON.stringify(fullBackup, null, 2)], { type: "application/json" });
      const url = URL.createObjectURL(blob);
      const a = document.createElement("a");
      a.href = url;
      a.download = `mr-simple-academy-question-bank-${new Date().toISOString().slice(0, 10)}.json`;
      document.body.appendChild(a);
      a.click();
      a.remove();
      URL.revokeObjectURL(url);
      notify(`মোট ${fullBackup.length}টি সেটের ব্যাকআপ ডাউনলোড হয়েছে!`);
    } catch (x) {
      setError(x.message);
    } finally {
      setBusy(false);
    }
  }

  async function loadPaperTemplate(tid) {
    setPaperTemplateId(tid);
    if (!tid) {
      setPaperQuestions([]);
      return;
    }
    setPaperLoading(true);
    setError("");
    try {
      const qs = await rpc("admin_list_template_questions", { p_template_id: tid });
      setPaperQuestions(qs || []);
    } catch (x) {
      setError(x.message);
    } finally {
      setPaperLoading(false);
    }
  }

  // ── Admin: Schedule Exam Handlers ──
  async function scheduleTemplate(e) {
    e.preventDefault();
    try {
      if (!schedule.student_ids.length) throw Error("কমপক্ষে একজন শিক্ষার্থী নির্বাচন করো।");
      const windowHours = Math.max(1, Number(schedule.window_hours || 12));
      let d;
      try {
        d = await rpc("admin_schedule_template", {
          p_template_id: schedule.template_id,
          p_starts_at: new Date(schedule.starts_at).toISOString(),
          p_duration_minutes: Number(schedule.duration),
          p_student_ids: schedule.student_ids,
          p_window_hours: windowHours
        });
      } catch (rpcErr) {
        const msg = rpcErr?.message || "";
        if (msg.includes("does not exist") || msg.includes("Could not find the function") || rpcErr?.code === "PGRST202") {
          d = await rpc("admin_schedule_template", {
            p_template_id: schedule.template_id,
            p_starts_at: new Date(schedule.starts_at).toISOString(),
            p_duration_minutes: Number(schedule.duration),
            p_student_ids: schedule.student_ids
          });
          notify(`পরীক্ষা Schedule হয়েছে (${d.assigned_count} জন)। Custom ${windowHours}h উইন্ডো চালু করতে Supabase-এ v2.0-migration.sql রান করুন।`);
          await loadAdmin();
          setSchedule({ template_id: "", starts_at: "", duration: 30, window_hours: 12, student_ids: [] });
          setPage("scheduled");
          return;
        }
        throw rpcErr;
      }
      await loadAdmin();
      setSchedule({ template_id: "", starts_at: "", duration: 30, window_hours: 12, student_ids: [] });
      notify(`পরীক্ষা Schedule হয়েছে (${windowHours} ঘণ্টা উইন্ডো)। ${d.assigned_count} জন শিক্ষার্থী বরাদ্দ পেয়েছে।`);
      setPage("scheduled");
    } catch (x) {
      setError(x.message);
    }
  }

  async function deleteScheduledExam(e) {
    if (!confirm(`"${e.title}" পরীক্ষাটি ডিলিট করতে চান? শিক্ষার্থীদের কাছে এই পরীক্ষা আর থাকবে না।`)) return;
    try {
      await rpc("admin_delete_exam", { p_exam_id: e.id });
      await loadAdmin();
      notify("Scheduled Exam ডিলিট হয়েছে।");
    } catch (x) {
      setError(x.message);
    }
  }

  // ── Admin: Student Management Handlers ──
  async function addStudent(e) {
    e.preventDefault();
    try {
      const accessCode = newStudent.access_code.trim();
      await rpc("admin_create_student", {
        p_name: newStudent.name.trim(),
        p_class_name: newStudent.class_name.trim(),
        p_roll_no: newStudent.roll_no.trim(),
        p_access_code: accessCode
      });
      setLastCreatedCode({ name: newStudent.name.trim(), code: accessCode });
      setNewStudent({ name: "", class_name: "", roll_no: "", access_code: "" });
      await loadAdmin();
      notify("নতুন শিক্ষার্থী সফলভাবে যোগ হয়েছে।");
    } catch (x) {
      setError(x.message);
    }
  }

  async function updateStudent(e) {
    e.preventDefault();
    if (!editingStudent) return;
    try {
      await rpc("admin_update_student", {
        p_student_id: editingStudent.id,
        p_name: editingStudent.name.trim(),
        p_class_name: editingStudent.class_name.trim(),
        p_roll_no: editingStudent.roll_no.trim()
      });
      setEditingStudent(null);
      await loadAdmin();
      notify("শিক্ষার্থীর তথ্য আপডেট হয়েছে।");
    } catch (x) {
      setError(x.message);
    }
  }

  async function deleteStudent(s) {
    if (!confirm(`"${s.name}" শিক্ষার্থীকে মুছে ফেলতে চান? শিক্ষার্থীর সব ইতিহাস মুছে যাবে।`)) return;
    try {
      await rpc("admin_delete_student", { p_student_id: s.id });
      await loadAdmin();
      notify("শিক্ষার্থী মুছে ফেলা হয়েছে।");
    } catch (x) {
      setError(x.message);
    }
  }

  async function saveResetCode(e) {
    e.preventDefault();
    if (!resetCodeModal || !resetCodeModal.newCode) return;
    try {
      await rpc("admin_reset_student_code", {
        p_student_id: resetCodeModal.id,
        p_new_code: resetCodeModal.newCode.trim()
      });
      notify(`${resetCodeModal.name}-এর নতুন Access Code সংরক্ষিত: ${resetCodeModal.newCode.trim()}`);
      setResetCodeModal(null);
      await loadAdmin();
    } catch (x) {
      setError(x.message);
    }
  }

  // ── Admin: Grading Handlers ──
  async function openGrade(a) {
    setGrading(a);
    setFeedback(a.teacher_feedback || "");
    setGradingMarks(a.written_marks || {});
    const urls = {};
    for (const f of a.answer_files || []) {
      try {
        urls[f.id] = (await fileAction({ action: "admin-answer-url", file_id: f.id })).signed_url;
      } catch {}
    }
    setAnswerUrls(urls);
  }

  async function saveGrade() {
    try {
      await rpc("admin_grade_attempt", {
        p_attempt_id: grading.id,
        p_written_marks: gradingMarks,
        p_feedback: feedback
      });
      setGrading(null);
      await loadAdmin();
      notify("ফলাফল ও মার্কস সফলভাবে প্রকাশ করা হয়েছে!");
    } catch (x) {
      setError(x.message);
    }
  }

  // Navigation Items
  const pendingAttemptsCount = attempts.filter(a => a.status === "submitted" && a.graded_at == null).length;
  const adminNav = [
    { id: "overview", icon: "📊", label: "Dashboard", bangla: "ওভারভিউ" },
    { id: "students", icon: "👨‍🎓", label: "Students", bangla: "শিক্ষার্থী তালিকা", badge: students.length },
    { id: "tuition", icon: "📅", label: "Tuition Tracker", bangla: "টিউশন হাজিরা" },
    { id: "payments", icon: "💰", label: "Tuition Fees", bangla: "বেতন ও আয়" },
    { id: "question-bank", icon: "📚", label: "Question Bank", bangla: "প্রশ্ন ব্যাংক", badge: templates.filter(t => !t.is_archived).length },
    { id: "chapter-tracker", icon: "🎯", label: "Chapter Progress", bangla: "অধ্যায় ও প্রশ্ন ট্র্যাকার" },
    { id: "practice-access", icon: "🧠", label: "Practice Control", bangla: "প্র্যাকটিস কন্ট্রোল" },
    { id: "paper-pdf", icon: "🖨️", label: "Question Paper PDF", bangla: "প্রশ্নপত্র ও PDF" },
    { id: "schedule", icon: "⏰", label: "Schedule Exam", bangla: "পরীক্ষা শিডিউল" },
    { id: "scheduled", icon: "📋", label: "Scheduled Exams", bangla: "নির্ধারিত পরীক্ষা", badge: scheduled.length },
    { id: "submissions", icon: "📝", label: "Submissions & Grading", bangla: "খাতা মূল্যায়ন", badge: pendingAttemptsCount, badgeUrgent: pendingAttemptsCount > 0 }
  ];

  if (!supabase) {
    return (
      <div className="setup">
        <h1>Mr. Simple Academy</h1>
        <p>.env ফাইলে Supabase URL ও Key বসাও।</p>
      </div>
    );
  }

  // ── Minimal Public Homepage & Login Portal ──
  if (!student && !admin) {
    return (
      <div className="home-wrapper minimal-home">
        {/* Minimal Top Navigation */}
        <header className="home-nav minimal-nav">
          <div className="nav-container">
            <div className="home-logo">
              <span className="logo-icon">🎓</span>
              <b>MR. SIMPLE ACADEMY</b>
            </div>
            <button
              type="button"
              className="btn ghost small"
              onClick={() => { setAdminMode(!adminMode); setError(""); }}
            >
              {adminMode ? "Student Login" : "Admin Login"}
            </button>
          </div>
        </header>

        {/* Centered Minimal Login Area */}
        <main className="minimal-main">
          <div className="minimal-intro">
            <h1>অনলাইন পরীক্ষা পোর্টাল</h1>
            <p>অ্যাক্সেস কোড দিয়ে পরীক্ষা দিন ও ফলাফল দেখুন</p>
          </div>

          <div className="portal-card minimal-card">
            <div className="minimal-card-head">
              <h2>{adminMode ? "Admin Sign In" : "Student Login"}</h2>
              <p>{adminMode ? "শিক্ষক অ্যাকাউন্টে প্রবেশ করুন" : "তোমার অ্যাক্সেস কোড দিয়ে প্রবেশ করো"}</p>
            </div>

            <form onSubmit={adminMode ? adminLogin : studentLogin} className="portal-form">
              {adminMode ? (
                <>
                  <label>Admin Email</label>
                  <input
                    type="email"
                    name="email"
                    autoComplete="email"
                    placeholder="admin@mrsimple.com"
                    value={email}
                    onChange={e => setEmail(e.target.value)}
                    required
                  />
                  <label>Password</label>
                  <input
                    type="password"
                    name="password"
                    autoComplete="current-password"
                    placeholder="••••••••"
                    value={password}
                    onChange={e => setPassword(e.target.value)}
                    required
                  />
                </>
              ) : (
                <>
                  <div style={{ display: "flex", justifyContent: "space-between", alignItems: "center" }}>
                    <label style={{ margin: 0 }}>Access Code</label>
                    {code && (
                      <button
                        type="button"
                        className="text-btn"
                        style={{ padding: "2px 4px", fontSize: "11px", color: "#8b97a9" }}
                        onClick={() => { setCode(""); localStorage.removeItem("msa_saved_code"); }}
                      >
                        ✕ মুছুন
                      </button>
                    )}
                  </div>
                  <input
                    value={code}
                    onChange={e => setCode(e.target.value)}
                    placeholder="MSA-123456"
                    required
                  />
                  <label className="remember-code-label">
                    <input
                      type="checkbox"
                      checked={rememberCode}
                      onChange={e => {
                        setRememberCode(e.target.checked);
                        if (!e.target.checked) localStorage.removeItem("msa_saved_code");
                      }}
                    />
                    <span>Access Code মনে রাখো</span>
                  </label>
                </>
              )}

              <button className="btn primary full portal-submit-btn" disabled={busy}>
                {busy ? "যাচাই করা হচ্ছে..." : (adminMode ? "Sign In" : "প্রবেশ করো →")}
              </button>
            </form>

            {error && <div className="error" style={{ marginTop: "14px" }}>{error}</div>}

            <div className="portal-footer">
              <button
                type="button"
                className="text-btn"
                onClick={() => { setAdminMode(!adminMode); setError(""); }}
              >
                {adminMode ? "← Student Login" : "শিক্ষক লগইন (Admin) →"}
              </button>
            </div>
          </div>
        </main>

        {/* Minimal Single-Line Footer */}
        <footer className="minimal-footer">
          <span>© {new Date().getFullYear()} Mr. Simple Academy · Hasnat Sajib (CSE, SEC)</span>
          <a href="tel:01897410417">📞 01897410417</a>
        </footer>
      </div>
    );
  }

  // ── Active Exam Screen (With Live Countdown) ──
  if (student && activeExam) {
    return (
      <div className="student-shell">
        <header className="topbar">
          <b>🎓 MR. SIMPLE ACADEMY</b>
          <button className="btn ghost" onClick={() => setActiveExam(null)}>ড্যাশবোর্ডে ফিরুন</button>
        </header>
        <main className="content narrow">
          <div className="exam-top-bar">
            <div>
              <h1 style={{ margin: "0 0 4px", fontSize: "20px", color: "#1b3256" }}>{activeExam.title}</h1>
              <p style={{ margin: 0, fontSize: "13px", color: "#697a92" }}>
                {activeExam.subject} · মোট {activeExam.total_marks} নম্বর · {activeExam.duration_minutes} মিনিট
              </p>
            </div>
            <ExamCountdownTimer 
              startsAt={activeExam.started_at || new Date().toISOString()} 
              durationMinutes={activeExam.duration_minutes} 
              onTimeUp={submitExam} 
            />
          </div>

          {examQuestions.map((q, i) => (
            <section className="card question-card" key={q.id}>
              <small>QUESTION {i + 1} · {q.marks} MARKS</small>
              <MathText text={q.question_text} />
              {(q.files || []).map(f => (
                <p key={f.id}><a href={questionUrls[f.id]} target="_blank" rel="noreferrer">{f.file_name} দেখো ↗</a></p>
              ))}
              {q.question_type === "mcq" ? (
                <div className="answer-options">
                  {(q.options || []).map((o, j) => (
                    <label key={j}>
                      <input 
                        type="radio" 
                        name={q.id} 
                        checked={answers[q.id] === o} 
                        onChange={() => setAnswers({ ...answers, [q.id]: o })} 
                      />
                      <MathText text={o} />
                    </label>
                  ))}
                </div>
              ) : (
                <>
                  <textarea 
                    rows="5" 
                    placeholder="এখানে লিখিত উত্তর টাইপ করতে পারো..." 
                    value={answers[q.id] || ""} 
                    onChange={e => setAnswers({ ...answers, [q.id]: e.target.value })} 
                  />
                  <label className="file-pick">
                    উত্তরের ছবি/PDF আপলোড করো
                    <input 
                      type="file" 
                      accept={ACCEPT} 
                      disabled={uploadingQuestionId === q.id} 
                      onChange={async e => {
                        const f = e.target.files?.[0];
                        try {
                          if (f) {
                            await uploadAnswer(q.id, f);
                            notify("উত্তরপত্র সফলভাবে আপলোড হয়েছে।");
                          }
                        } catch (x) {
                          setError(x.message || "উত্তরপত্র Upload করা যায়নি।");
                        }
                        e.target.value = "";
                      }} 
                    />
                    {uploadingQuestionId === q.id && <small className="uploading-status">ফাইল Upload হচ্ছে, অপেক্ষা করো...</small>}
                    {(uploadedAnswerNames[q.id] || []).map((name, index) => (
                      <small className="uploaded-status" key={index}>✓ {name} — আপলোড হয়েছে</small>
                    ))}
                  </label>
                </>
              )}
            </section>
          ))}

          {error && <p className="error">{error}</p>}
          <div style={{ marginTop: "20px", display: "flex", justifyContent: "flex-end" }}>
            <button className="btn primary" style={{ padding: "12px 28px", fontSize: "15px" }} onClick={submitExam}>
              Submit Exam
            </button>
          </div>
        </main>
      </div>
    );
  }

  // ── Student Dashboard (4 Sections: Assigned, Submitting, Results, Tuition) ──
  if (student) {
    const monthTuitionSessions = tuitionSessions.filter(ts => ts.session_date && ts.session_date.startsWith(tuitionMonth));
    const currentMonthPrefix = new Date().toISOString().slice(0, 7);
    const thisMonthCount = tuitionSessions.filter(ts => ts.session_date && ts.session_date.startsWith(currentMonthPrefix)).length;
    const monthlyTarget = Number(student.monthly_target || 12);

    const [tYear, tMonth] = tuitionMonth.split("-").map(Number);
    const daysInMonth = new Date(tYear, tMonth, 0).getDate();
    const firstDayWeekday = new Date(tYear, tMonth - 1, 1).getDay();
    const tuitionSessionMap = {};
    monthTuitionSessions.forEach(ts => { tuitionSessionMap[ts.session_date] = ts; });

    return (
      <div className="student-shell">
        <header className="topbar">
          <b>🎓 MR. SIMPLE ACADEMY</b>
          <button className="btn ghost" onClick={logout}>Logout</button>
        </header>
        <main className="content">
          <div className="student-profile-bar">
            <div className="student-info-left">
              <div className="student-big-avatar">{(student.name || "S")[0]}</div>
              <div>
                <span className="badge-pill-success" style={{ fontSize: "11px" }}>● স্টুডেন্ট পোর্টাল সক্রিয়</span>
                <h1 style={{ margin: "4px 0", fontSize: "24px", color: "#19365f" }}>স্বাগতম, {student.name}!</h1>
                <p style={{ margin: 0, color: "#687a93", fontSize: "13px" }}>
                  {student.class_name ? `শ্রেণি / ব্যাচ: ${student.class_name}` : "সাধারণ শিক্ষার্থী"} {student.roll_no ? `· রোল: ${student.roll_no}` : ""}
                </p>
              </div>
            </div>

            <div className="student-quick-stats">
              <div className={`quick-stat-box stat-blue ${studentTab === "assigned" ? "active" : ""}`} onClick={() => setStudentTab("assigned")}>
                <small>📅 বরাদ্দকৃত পরীক্ষা</small>
                <b>{(student.exams || []).length} টি</b>
              </div>
              <div className={`quick-stat-box stat-amber ${studentTab === "submitting" ? "active" : ""}`} onClick={() => setStudentTab("submitting")}>
                <small>⏳ মূল্যায়নাধীন খাতা</small>
                <b>{submittingExams.length} টি</b>
              </div>
              <div className={`quick-stat-box stat-green ${studentTab === "results" ? "active" : ""}`} onClick={() => setStudentTab("results")}>
                <small>🏆 ফলাফল প্রকাশিত</small>
                <b>{results.length} টি</b>
              </div>
              <div className={`quick-stat-box stat-purple ${studentTab === "tuition" ? "active" : ""}`} onClick={() => setStudentTab("tuition")}>
                <small>📖 Tuition Class</small>
                <b>{thisMonthCount} / {monthlyTarget} দিন</b>
              </div>
              <div className={`quick-stat-box stat-indigo ${studentTab === "practice" ? "active" : ""}`} onClick={() => setStudentTab("practice")}>
                <small>🧠 Practice MCQ</small>
                <b>{practiceSets.length} টি সেট</b>
              </div>
            </div>
          </div>

          <div className="student-tabs">
            <button className={`tab-btn ${studentTab === "assigned" ? "active" : ""}`} onClick={() => setStudentTab("assigned")}>
              📅 Assigned Exams <span className="tab-badge">{(student.exams || []).length}</span>
            </button>
            <button className={`tab-btn ${studentTab === "submitting" ? "active" : ""}`} onClick={() => setStudentTab("submitting")}>
              ⏳ Submitting <span className="tab-badge">{submittingExams.length}</span>
            </button>
            <button className={`tab-btn ${studentTab === "results" ? "active" : ""}`} onClick={() => setStudentTab("results")}>
              🏆 Results <span className="tab-badge">{results.length}</span>
            </button>
            <button className={`tab-btn ${studentTab === "tuition" ? "active" : ""}`} onClick={() => setStudentTab("tuition")}>
              📖 Tuition Class <span className="tab-badge">{thisMonthCount}/{monthlyTarget}</span>
            </button>
            <button className={`tab-btn ${studentTab === "practice" ? "active" : ""}`} onClick={() => setStudentTab("practice")}>
              🧠 Practice MCQ <span className="tab-badge">{practiceSets.length}</span>
            </button>
          </div>

          {studentTab === "assigned" && (
            <div>
              <div className="student-section-heading">
                <div>
                  <h2>বরাদ্দকৃত পরীক্ষা (Assigned Exams)</h2>
                  <p>শিক্ষক কর্তৃক নির্ধারিত পরীক্ষাগুলো নির্দিষ্ট সময়ের মধ্যে সম্পন্ন করো।</p>
                </div>
              </div>

              {(student.exams || []).length === 0 ? (
                <div className="empty-state">বর্তমানে তোমার জন্য কোনো পরীক্ষা নির্ধারিত নেই।</div>
              ) : (
                <div className="card-grid">
                  {(student.exams || []).map(e => (
                    <AssignedExamCard key={e.id} exam={e} onStart={startExam} />
                  ))}
                </div>
              )}
            </div>
          )}

          {studentTab === "submitting" && (
            <div>
              <div className="student-section-heading">
                <div>
                  <h2>জমা দেওয়া পরীক্ষা (Submitting Exams)</h2>
                  <p>যেসব পরীক্ষা তুমি সাবমিট করেছো এবং শিক্ষক কর্তৃক মূল্যায়নের অপেক্ষায় রয়েছে।</p>
                </div>
              </div>

              {submittingExams.length === 0 ? (
                <div className="empty-state">বর্তমানে মূল্যায়নাধীন কোনো পরীক্ষা জমা নেই।</div>
              ) : (
                <div className="card-grid">
                  {submittingExams.map(s => (
                    <article className="modern-exam-card" key={s.attempt_id}>
                      <div>
                        <div className="exam-card-header">
                          <span className="exam-tag submitting">Under Review</span>
                          <span style={{ fontSize: "11px", color: "#8998ab" }}>{new Date(s.submitted_at).toLocaleDateString("bn-BD")}</span>
                        </div>
                        <h3 style={{ margin: "0 0 6px", fontSize: "17px", color: "#1b3256" }}>{s.title}</h3>
                        <p style={{ margin: "0 0 12px", color: "#687a93", fontSize: "13px" }}>{s.subject}</p>

                        <div className="exam-meta-pills">
                          <span className="meta-pill">মোট নম্বর: {s.total_marks}</span>
                          {s.mcq_total > 0 && <span className="meta-pill">MCQ স্কোর: {s.mcq_score}/{s.mcq_total}</span>}
                        </div>

                        <div className="eval-status-box">
                          <div className="eval-spinner" />
                          <span style={{ fontSize: "12px", color: "#956e18", fontWeight: 600 }}>শিক্ষক তোমার উত্তরপত্র মূল্যায়ন করছেন...</span>
                        </div>
                      </div>
                    </article>
                  ))}
                </div>
              )}
            </div>
          )}

          {studentTab === "results" && (
            <div>
              <div className="student-section-heading results-heading">
                <div>
                  <h2>পরীক্ষার ফলাফল ও মূল্যায়ন (Results & Performance)</h2>
                  <p>শিক্ষক কর্তৃক মূল্যায়িত সকল পরীক্ষার ফলাফল, অর্জিত নম্বর ও শিক্ষকের পরামর্শ।</p>
                </div>
                <span className="count-pill">{results.length}টি পরীক্ষা</span>
              </div>

              {results.length === 0 ? (
                <div className="empty-state">এখনো কোনো পরীক্ষার ফলাফল প্রকাশিত হয়নি।</div>
              ) : (
                <div className="results-modern-grid">
                  {results.map(r => {
                    const pct = r.total_marks > 0 ? Math.round((r.final_score / r.total_marks) * 100) : 0;
                    const isHigh = pct >= 80;
                    const isMedium = pct >= 50 && pct < 80;
                    const scoreTheme = isHigh ? "score-high" : (isMedium ? "score-medium" : "score-low");

                    return (
                      <article className="result-card-item" key={r.attempt_id}>
                        <div className="result-card-main">
                          <div className="result-info-header">
                            <span className="subject-tag">{r.subject || "সাধারণ বিষয়"}</span>
                            <span className="result-date-chip">
                              🗓️ {r.submitted_at ? new Date(r.submitted_at).toLocaleString("bn-BD") : "—"}
                            </span>
                          </div>

                          <h3 className="result-card-title">{r.exam_title}</h3>

                          {/* Teacher's Feedback Quote Bubble */}
                          <div className="result-feedback-box">
                            <span className="feedback-icon">💬</span>
                            <div className="feedback-content">
                              <b>শিক্ষকের মন্তব্য:</b>
                              <p>
                                {r.teacher_feedback 
                                  ? `"${r.teacher_feedback}"` 
                                  : (r.is_graded ? "কোনো মন্তব্য নেই। চমৎকার প্রচেষ্টা!" : "শিক্ষক খাতা মূল্যায়ন করছেন, শীঘ্রই মন্তব্য প্রকাশিত হবে।")}
                              </p>
                            </div>
                          </div>
                        </div>

                        <div className="result-card-side">
                          <div className={`score-display-box ${scoreTheme}`}>
                            {r.is_graded ? (
                              <>
                                <small>অর্জিত নম্বর</small>
                                <div className="score-val">
                                  <strong>{r.final_score}</strong>
                                  <span>/{r.total_marks}</span>
                                </div>
                                <span className="score-pct-chip">{pct}% স্কোর</span>
                              </>
                            ) : (
                              <span className="eval-wait-chip">⏳ মূল্যায়ন চলছে</span>
                            )}
                          </div>

                          <div className="result-action-col">
                            <button 
                              className="btn primary small review-action-btn" 
                              disabled={!r.is_graded} 
                              onClick={() => openReview(r.attempt_id)}
                            >
                              📖 উত্তরমালা ও ব্যাখ্যা
                            </button>
                            <button 
                              className="btn outline small retake-action-btn" 
                              disabled={!r.is_graded} 
                              onClick={() => retakeExam(r)}
                            >
                              🔄 {r.is_graded ? "আবার পরীক্ষা দাও" : "ফলাফলের অপেক্ষায়"}
                            </button>
                          </div>
                        </div>
                      </article>
                    );
                  })}
                </div>
              )}
            </div>
          )}

          {/* ── Section 4: Tuition Class ── */}
          {studentTab === "tuition" && (
            <div>
              <div className="student-section-heading">
                <div>
                  <h2>Tuition Class</h2>
                </div>
                <div style={{ display: "flex", alignItems: "center", gap: "8px" }}>
                  <label style={{ margin: 0, fontSize: "12px" }}>মাস নির্বাচন:</label>
                  <input 
                    type="month" 
                    value={tuitionMonth} 
                    onChange={e => setTuitionMonth(e.target.value)} 
                    style={{ width: "auto", padding: "7px 12px", fontSize: "13px" }}
                  />
                </div>
              </div>

              {/* Monthly Progress Summary */}
              <section className="card tuition-progress-card">
                <div className="tuition-progress-head">
                  <div>
                    <small style={{ color: "#718096", fontWeight: 700 }}>মাসিক টিউশন অগ্রগতি ({tuitionMonth})</small>
                    <h3 style={{ margin: "4px 0 0", fontSize: "22px", color: "#19365f" }}>
                      {monthTuitionSessions.length} / {monthlyTarget} দিন সম্পন্ন
                    </h3>
                  </div>
                  {monthTuitionSessions.length >= monthlyTarget ? (
                    <span className="badge-pill-success" style={{ fontSize: "12px", padding: "6px 12px" }}>
                      ✅ এই মাসের {monthlyTarget} দিন পূর্ণ হয়েছে!
                    </span>
                  ) : (
                    <span className="badge-pill-warning" style={{ fontSize: "12px", padding: "6px 12px" }}>
                      ⏳ আরও {monthlyTarget - monthTuitionSessions.length} দিন বাকি
                    </span>
                  )}
                </div>
                <div className="tuition-progress-track">
                  <div 
                    className="tuition-progress-fill" 
                    style={{ width: `${Math.min(100, Math.round((monthTuitionSessions.length / monthlyTarget) * 100))}%` }}
                  />
                </div>
              </section>

              <div className="tuition-grid-layout">
                {/* Interactive Monthly Calendar */}
                <section className="card">
                  <h3 style={{ margin: "0 0 14px", fontSize: "16px", color: "#19365f" }}>📅 মাসিক ক্যালেন্ডার ভিউ</h3>
                  <div className="calendar-weekdays">
                    {["রবি", "সোম", "মঙ্গল", "বুধ", "বৃহ", "শুক্র", "শনি"].map(d => (
                      <div key={d} className="calendar-weekday">{d}</div>
                    ))}
                  </div>
                  <div className="calendar-days-grid">
                    {Array.from({ length: firstDayWeekday }).map((_, idx) => (
                      <div key={`empty-${idx}`} className="calendar-day empty" />
                    ))}
                    {Array.from({ length: daysInMonth }).map((_, idx) => {
                      const day = idx + 1;
                      const dateStr = `${tuitionMonth}-${String(day).padStart(2, "0")}`;
                      const session = tuitionSessionMap[dateStr];
                      const isToday = dateStr === new Date().toISOString().slice(0, 10);
                      return (
                        <div 
                          key={day} 
                          className={`calendar-day ${session ? "taught" : ""} ${isToday ? "today" : ""}`}
                          title={session ? `ক্লাস হয়েছে${session.topic ? `: ${session.topic}` : ""}` : ""}
                        >
                          <span>{day}</span>
                          {session && <small className="day-check">✓</small>}
                        </div>
                      );
                    })}
                  </div>
                </section>

                {/* Date-by-date list */}
                <section className="card">
                  <h3 style={{ margin: "0 0 14px", fontSize: "16px", color: "#19365f" }}>
                    📝 যে যে দিন ক্লাস হয়েছে ({monthTuitionSessions.length} দিন)
                  </h3>
                  {monthTuitionSessions.length === 0 ? (
                    <div className="empty-state">এই মাসে এখনো কোনো ক্লাস রেকর্ড করা হয়নি।</div>
                  ) : (
                    <div className="tuition-date-list">
                      {monthTuitionSessions.map((ts, idx) => (
                        <div className="tuition-date-item" key={ts.id}>
                          <div className="tuition-day-badge">#{monthTuitionSessions.length - idx}</div>
                          <div style={{ flex: 1, minWidth: 0 }}>
                            <b>
                              {new Date(ts.session_date + "T00:00:00").toLocaleDateString("bn-BD", {
                                weekday: "long",
                                day: "numeric",
                                month: "long",
                                year: "numeric"
                              })}
                            </b>
                            {ts.topic && <small style={{ display: "block", color: "#4a5568", marginTop: "3px" }}>টপিক: {ts.topic}</small>}
                          </div>
                          <span className="badge-pill-success">✓ সম্পন্ন</span>
                        </div>
                      ))}
                    </div>
                  )}
                </section>
              </div>
            </div>
          )}

          {/* ── Section 5: Practice MCQ ── */}
          {studentTab === "practice" && (() => {
            const practiceSubjects = [...new Set(practiceSets.map(s => s.subject).filter(Boolean))].sort();
            const visiblePracticeSets = practiceSets.filter(
              s => !practiceFilterSubject || s.subject === practiceFilterSubject
            );

            if (practiceActiveSet) {
              const qs = practiceActiveSet.questions || [];
              const answeredIds = Object.keys(practiceAnswers);
              const correctCount = qs.filter(
                q => practiceAnswers[q.id] && practiceAnswers[q.id] === q.correct_answer
              ).length;
              const wrongCount = answeredIds.length - correctCount;

              return (
                <div>
                  <div className="practice-runner-bar card">
                    <div>
                      <div style={{ display: "flex", gap: "6px", flexWrap: "wrap", marginBottom: "4px" }}>
                        <span className="subject-tag">{practiceActiveSet.template.subject}</span>
                        <span className="chapter-tag">{practiceActiveSet.template.chapter_name}</span>
                      </div>
                      <h2 style={{ margin: 0, fontSize: "18px", color: "#19365f" }}>
                        {practiceActiveSet.template.title}
                      </h2>
                    </div>
                    <div className="practice-runner-stats">
                      <span className="practice-stat-pill green">✓ সঠিক: {correctCount}</span>
                      <span className="practice-stat-pill red">✕ ভুল: {wrongCount}</span>
                      <span className="practice-stat-pill blue">
                        উত্তর: {answeredIds.length} / {qs.length}
                      </span>
                    </div>
                    <div style={{ display: "flex", gap: "8px", flexWrap: "wrap" }}>
                      <button
                        type="button"
                        className="btn outline small"
                        onClick={() => setPracticeAnswers({})}
                      >
                        🔄 আবার শুরু (Reset)
                      </button>
                      <button
                        type="button"
                        className="btn ghost small"
                        onClick={() => {
                          setPracticeActiveSet(null);
                          setPracticeAnswers({});
                        }}
                      >
                        ← সেট তালিকায় ফিরুন
                      </button>
                    </div>
                  </div>

                  {qs.length === 0 ? (
                    <div className="empty-state">এই সেটে কোনো MCQ প্রশ্ন নেই।</div>
                  ) : (
                    <div className="practice-q-list">
                      {qs.map((q, idx) => {
                        const picked = practiceAnswers[q.id];
                        const isAnswered = picked !== undefined;
                        const isCorrect = picked === q.correct_answer;

                        return (
                          <section className="card practice-q-card" key={q.id}>
                            <div className="practice-q-top">
                              <small>QUESTION {idx + 1} OF {qs.length}</small>
                              {isAnswered && (
                                <span className={`tracker-status-pill ${isCorrect ? "done" : "pending"}`}>
                                  {isCorrect ? "✓ সঠিক উত্তর!" : "✕ ভুল উত্তর"}
                                </span>
                              )}
                            </div>
                            <MathText text={q.question_text} />

                            <div className="practice-options">
                              {(q.options || []).map((opt, oi) => {
                                const isThisPicked = picked === opt;
                                const isThisCorrect = opt === q.correct_answer;
                                let cls = "practice-option-btn";
                                if (isAnswered) {
                                  if (isThisCorrect) cls += " correct";
                                  else if (isThisPicked) cls += " wrong";
                                  else cls += " dimmed";
                                }
                                return (
                                  <button
                                    type="button"
                                    key={oi}
                                    disabled={isAnswered}
                                    className={cls}
                                    onClick={() =>
                                      setPracticeAnswers(prev => ({ ...prev, [q.id]: opt }))
                                    }
                                  >
                                    <span className="opt-letter">{String.fromCharCode(65 + oi)}</span>
                                    <span className="opt-content">
                                      <MathText text={opt} />
                                    </span>
                                    {isAnswered && isThisCorrect && <span className="opt-mark">✓</span>}
                                    {isAnswered && isThisPicked && !isThisCorrect && <span className="opt-mark">✕</span>}
                                  </button>
                                );
                              })}
                            </div>

                            {isAnswered && (
                              <div className="practice-feedback-box">
                                <div className="practice-correct-line">
                                  <b>সঠিক উত্তর:</b> <MathText text={q.correct_answer || "—"} />
                                </div>
                                {q.explanation && (
                                  <div className="practice-explanation-line">
                                    <b>💡 ব্যাখ্যা:</b>
                                    <MathText text={q.explanation} />
                                  </div>
                                )}
                              </div>
                            )}
                          </section>
                        );
                      })}
                    </div>
                  )}
                </div>
              );
            }

            return (
              <div>
                <div className="student-section-heading">
                  <div>
                    <h2>Practice MCQ (নিজে নিজে অনুশীলন)</h2>
                    <p>বিষয় ও অধ্যায় বেছে নিয়ে MCQ প্র্যাকটিস করো — উত্তর দেওয়ার সাথে সাথেই সঠিক উত্তর ও ব্যাখ্যা দেখতে পাবে।</p>
                  </div>
                  {practiceSubjects.length > 0 && (
                    <select
                      value={practiceFilterSubject}
                      onChange={e => setPracticeFilterSubject(e.target.value)}
                      style={{ width: "auto", minWidth: "200px", padding: "8px 12px", fontSize: "13px" }}
                    >
                      <option value="">সকল বিষয় (All Subjects)</option>
                      {practiceSubjects.map(sub => (
                        <option key={sub} value={sub}>{sub}</option>
                      ))}
                    </select>
                  )}
                </div>

                {practiceSets.length === 0 ? (
                  <div className="empty-state">
                    তোমার জন্য এখনো কোনো Practice MCQ অধ্যায় অনুমোদিত হয়নি। শিক্ষক অনুমোদন দিলে এখানে দেখতে পাবে।
                  </div>
                ) : visiblePracticeSets.length === 0 ? (
                  <div className="empty-state">এই বিষয়ে কোনো Practice MCQ সেট পাওয়া যায়নি।</div>
                ) : (
                  <div className="card-grid">
                    {visiblePracticeSets.map(ps => (
                      <article className="modern-exam-card" key={ps.id}>
                        <div>
                          <div className="exam-card-header">
                            <span className="subject-tag">{ps.subject}</span>
                            <span className="chapter-tag">{ps.chapter_name}</span>
                          </div>
                          <h3 style={{ margin: "10px 0 6px", fontSize: "16px", color: "#19365f" }}>
                            {ps.title}
                          </h3>
                          <p style={{ margin: "0 0 12px", color: "#687a93", fontSize: "13px" }}>
                            মোট {ps.mcq_count} টি MCQ প্রশ্ন {ps.description ? `· ${ps.description}` : ""}
                          </p>
                        </div>
                        <button
                          type="button"
                          className="btn primary full"
                          disabled={practiceLoading}
                          onClick={() => startPracticeSet(ps.id)}
                        >
                          {practiceLoading ? "লোড হচ্ছে..." : "🧠 প্র্যাকটিস শুরু করো →"}
                        </button>
                      </article>
                    ))}
                  </div>
                )}
              </div>
            );
          })()}

          {error && (
            <div className="error-banner" style={{ marginTop: "20px" }}>
              <span>⚠️ {error}</span>
              <button onClick={() => setError("")}>✕</button>
            </div>
          )}
          {notice && <div className="toast success-toast">{notice}</div>}
        </main>

        {/* ── Student Answer Review & Explanation Modal ── */}
        {reviewingAttempt && (
          <div className="modal-overlay">
            <div className="review-modal-card">
              <div className="section-head">
                <div>
                  <span className="exam-tag assigned">উত্তরমালার পর্যালোচনা ও ব্যাখ্যা</span>
                  <h2 style={{ marginTop: "6px" }}>{reviewData?.exam?.title || "পরীক্ষার ফলাফল"}</h2>
                  <p>{reviewData?.exam?.subject} · মোট পূর্ণমান: {reviewData?.exam?.total_marks} নম্বর</p>
                </div>
                <button className="text-btn" onClick={() => { setReviewingAttempt(null); setReviewData(null); }}>
                  ✕ বন্ধ করুন
                </button>
              </div>

              {reviewLoading ? (
                <div className="eval-status-box" style={{ margin: "30px 0" }}>
                  <div className="eval-spinner" />
                  <span>উত্তরমালার তথ্য লোড হচ্ছে, অপেক্ষা করো...</span>
                </div>
              ) : reviewData ? (
                <div>
                  {/* Score Top Banner */}
                  <div className="review-score-banner">
                    <div>
                      <small>সর্বমোট অর্জিত স্কোর</small>
                      <h3>{reviewData.attempt?.final_score} / {reviewData.exam?.total_marks}</h3>
                    </div>
                    {reviewData.attempt?.mcq_total > 0 && (
                      <div>
                        <small>MCQ স্কোর</small>
                        <h3 style={{ color: "#2b6cb0" }}>{reviewData.attempt?.mcq_score} / {reviewData.attempt?.mcq_total}</h3>
                      </div>
                    )}
                    {reviewData.attempt?.written_score > 0 && (
                      <div>
                        <small>লিখিত স্কোর</small>
                        <h3 style={{ color: "#2b6cb0" }}>{reviewData.attempt?.written_score} নম্বর</h3>
                      </div>
                    )}
                  </div>

                  {/* Questions & Explanations List */}
                  <div className="review-questions-list">
                    {(reviewData.questions || []).map((q, i) => {
                      const isMcq = q.question_type === "mcq";
                      const isCorrect = q.is_correct === true;
                      const isWrong = isMcq && q.student_answer && !isCorrect;

                      return (
                        <div className={`review-question-card ${isCorrect ? "q-correct" : (isWrong ? "q-wrong" : "")}`} key={q.id}>
                          <div className="review-q-header">
                            <span className="review-q-num">প্রশ্ন {i + 1}</span>
                            <div className="review-q-status">
                              {isMcq ? (
                                isCorrect ? (
                                  <span className="badge-pill-success">✓ সঠিক উত্তর (+{q.marks})</span>
                                ) : isWrong ? (
                                  <span className="badge-pill-danger">✗ ভুল উত্তর (০/{q.marks})</span>
                                ) : (
                                  <span className="badge-pill-warning">⚪ উত্তর দেওয়া হয়নি (০/{q.marks})</span>
                                )
                              ) : (
                                <span className="meta-pill">লিখিত প্রশ্ন ({q.marks} নম্বর)</span>
                              )}
                            </div>
                          </div>

                          <div className="review-q-text">
                            <MathText text={q.question_text} />
                          </div>

                          {/* Image files if any */}
                          {(q.files || []).map(f => (
                            <p className="template-file-link" key={f.id}>
                              📎 <span>{f.file_name}</span>
                            </p>
                          ))}

                          {/* MCQ Options Display */}
                          {isMcq && (
                            <div className="review-options-grid">
                              {(q.options || []).map((opt, j) => {
                                const isThisCorrect = (q.correct_answer === opt);
                                const isThisStudentChoice = (q.student_answer === opt);

                                let optClass = "review-opt-neutral";
                                if (isThisCorrect) optClass = "review-opt-correct";
                                else if (isThisStudentChoice && !isThisCorrect) optClass = "review-opt-wrong";

                                return (
                                  <div className={`review-opt-item ${optClass}`} key={j}>
                                    <div className="review-opt-radio">
                                      {String.fromCharCode(65 + j)}
                                    </div>
                                    <div className="review-opt-text">
                                      <MathText text={opt} />
                                    </div>
                                    {isThisCorrect && (
                                      <span className="opt-tag-correct">✓ সঠিক উত্তর</span>
                                    )}
                                    {isThisStudentChoice && !isThisCorrect && (
                                      <span className="opt-tag-wrong">✗ তোমার ভুল উত্তর</span>
                                    )}
                                    {isThisStudentChoice && isThisCorrect && (
                                      <span className="opt-tag-chosen">✓ তোমার উত্তর</span>
                                    )}
                                  </div>
                                );
                              })}
                            </div>
                          )}

                          {/* Written Question Answer */}
                          {!isMcq && (
                            <div className="student-written-answer-box" style={{ marginTop: "12px" }}>
                              <small style={{ color: "#718096", fontWeight: 700 }}>তোমার লিখিত উত্তর:</small>
                              <p style={{ margin: "4px 0 0" }}>{q.student_answer || "কোনো লিখিত উত্তর দেওয়া হয়নি।"}</p>
                            </div>
                          )}

                          {/* Explanation Box */}
                          <div className="explanation-box">
                            <div className="explanation-title">
                              <span>💡 সঠিক উত্তরের ব্যাখ্যা (Explanation):</span>
                            </div>
                            <div className="explanation-body">
                              {q.explanation ? (
                                <MathText text={q.explanation} />
                              ) : (
                                <p style={{ margin: 0, color: "#718096", fontSize: "13px" }}>
                                  সঠিক উত্তর: <b>{q.correct_answer || "—"}</b> (এই প্রশ্নের কোনো অতিরিক্ত ব্যাখ্যা দেওয়া হয়নি)
                                </p>
                              )}
                            </div>
                          </div>
                        </div>
                      );
                    })}
                  </div>

                  <div style={{ marginTop: "24px", display: "flex", justifyContent: "flex-end" }}>
                    <button className="btn primary" onClick={() => { setReviewingAttempt(null); setReviewData(null); }}>
                      ✕ বন্ধ করুন (Close)
                    </button>
                  </div>
                </div>
              ) : (
                <div className="empty-state">উত্তরমালার কোনো তথ্য পাওয়া যায়নি।</div>
              )}
            </div>
          </div>
        )}

        {/* Global Footer in Student Portal */}
        <AcademyFooter />
      </div>
    );
  }

  // ── Calculate Derived Data for Admin UX ──
  const uniqueClasses = [...new Set(students.map(s => s.class_name).filter(Boolean))].sort();
  const pendingAttempts = attempts.filter(a => a.status === "submitted" && a.graded_at == null);
  const gradedAttempts = attempts.filter(a => a.graded_at != null);

  // Filtered Students
  const filteredStudents = students.filter(s => {
    const matchesSearch = `${s.name} ${s.class_name || ""} ${s.roll_no || ""}`.toLowerCase().includes(studentSearch.toLowerCase());
    const matchesClass = !studentClassFilter || s.class_name === studentClassFilter;
    return matchesSearch && matchesClass;
  });

  // Filtered Scheduled Exams
  const filteredScheduled = scheduled.filter(e => {
    const matchesSearch = `${e.title} ${e.subject}`.toLowerCase().includes(scheduledSearch.toLowerCase());
    const isPast = new Date(e.starts_at).getTime() + (e.duration_minutes * 60 * 1000) < Date.now();
    if (scheduledStatusFilter === "upcoming") return matchesSearch && !isPast;
    if (scheduledStatusFilter === "past") return matchesSearch && isPast;
    return matchesSearch;
  });

  // Filtered Submissions
  const filteredAttempts = attempts.filter(a => {
    const matchesTab = submissionTab === "all" 
      ? true 
      : (submissionTab === "pending" ? (a.status === "submitted" && a.graded_at == null) : a.graded_at != null);
    const matchesSearch = `${a.student_name || ""} ${a.exam_title || ""}`.toLowerCase().includes(submissionSearch.toLowerCase());
    const matchesExam = !submissionExamFilter || a.exam_id === submissionExamFilter;
    return matchesTab && matchesSearch && matchesExam;
  });

  // Questions Marks Sum for active template
  const activeTemplateQuestionMarks = templateQuestions.reduce((sum, q) => sum + Number(q.marks || 0), 0);
  const targetTotalMarks = editingTemplate ? Number(editingTemplate.total_marks || 0) : 0;

  // ── ADMIN PANEL INTERFACE ────────────────────────────────────────
  return (
    <div className={mobileMenuOpen ? "admin-layout menu-open" : "admin-layout"}>
      {mobileMenuOpen && <button className="sidebar-backdrop" aria-label="Close menu" onClick={() => setMobileMenuOpen(false)} />}
      
      {/* ── Modern Admin Sidebar ── */}
      <aside className="sidebar">
        <div className="side-brand">
          <div className="brand-logo">MS</div>
          <div>
            <b>Mr. Simple</b>
            <small>ACADEMY ADMIN</small>
          </div>
        </div>

        <div className="side-label">ACADEMY MANAGEMENT</div>
        <nav>
          {adminNav.map(item => (
            <button
              key={item.id}
              className={page === item.id ? "nav-link active" : "nav-link"}
              onClick={() => { setPage(item.id); setError(""); setMobileMenuOpen(false); }}
            >
              <Icon>{item.icon}</Icon>
              <div style={{ flex: 1, minWidth: 0, textAlign: "left" }}>
                <span>{item.label}</span>
                <span className="nav-sublabel">{item.bangla}</span>
              </div>
              {item.badge !== undefined && item.badge > 0 && (
                <span className={`nav-count ${item.badgeUrgent ? "urgent-count" : ""}`}>
                  {item.badge}
                </span>
              )}
            </button>
          ))}
        </nav>

        <div className="side-bottom">
          <div className="admin-profile">
            <div className="avatar">A</div>
            <div>
              <b>Academy Teacher</b>
              <small>Administrator</small>
            </div>
          </div>
          <button className="nav-link logout-nav" onClick={logout}>
            <Icon>🚪</Icon>
            <span>Logout (প্রস্থান)</span>
          </button>
        </div>
      </aside>

      {/* ── Admin Main Area ── */}
      <section className="admin-main">
        <header className="admin-top">
          <div className="admin-top-left">
            <button className="mobile-menu-toggle" aria-label="Open menu" onClick={() => setMobileMenuOpen(!mobileMenuOpen)}>☰</button>
            <span className="mobile-brand">MSA</span>
            <small>
              {adminNav.find(n => n.id === page)?.bangla || "CONTROL PANEL"} · MR. SIMPLE ACADEMY
            </small>
          </div>
          <div className="top-actions">
            <span className="online-dot" /> 
            <span style={{ fontWeight: 600 }}>Active Online</span>
            <button className="btn ghost small" onClick={loadAdmin} title="রিলোড করুন">
              🔄 Refresh
            </button>
          </div>
        </header>

        <main className="admin-content">

          {/* ── OVERVIEW PAGE ── */}
          {page === "overview" && (
            <>
              <div className="page-heading">
                <div>
                  <h1>Dashboard Overview (এক নজরে ড্যাশবোর্ড)</h1>
                  <p>স্বাগতম! আপনার একাডেমির শিক্ষার্থী, প্রশ্নব্যাংক, টিউশন ও পরীক্ষার সার্বিক চিত্র।</p>
                </div>
                <div style={{ display: "flex", gap: "8px", flexWrap: "wrap" }}>
                  <button className="btn outline" onClick={() => setPage("tuition")}>📅 টিউশন হাজিরা</button>
                  <button className="btn outline" onClick={() => setPage("paper-pdf")}>🖨️ প্রশ্নপত্র PDF</button>
                  <button className="btn primary" onClick={() => setPage("schedule")}>🗓️ পরীক্ষা শিডিউল</button>
                </div>
              </div>

              {/* Quick Actions Bar */}
              <div className="admin-quick-actions">
                <button className="quick-action-pill" onClick={() => setPage("tuition")}>
                  <span>📅</span>
                  <div>
                    <b>আজকের টিউশন</b>
                    <small>
                      {adminTuitionSessions.filter(ts => ts.session_date === new Date().toISOString().slice(0, 10)).length} / {students.length} জন মার্কড
                    </small>
                  </div>
                </button>
                <button className="quick-action-pill" onClick={() => setPage("students")}>
                  <span>👨‍🎓</span>
                  <div>
                    <b>শিক্ষার্থী যোগ/তালিকা</b>
                    <small>{students.length} জন সক্রিয়</small>
                  </div>
                </button>
                <button className="quick-action-pill" onClick={() => setPage("question-bank")}>
                  <span>📚</span>
                  <div>
                    <b>প্রশ্ন ব্যাংক</b>
                    <small>{templates.filter(t => !t.is_archived).length} টি সেট</small>
                  </div>
                </button>
                <button className="quick-action-pill" onClick={() => setPage("chapter-tracker")}>
                  <span>🎯</span>
                  <div>
                    <b>অধ্যায় ট্র্যাকার</b>
                    <small>কোন অধ্যায় বাকি দেখুন</small>
                  </div>
                </button>
                <button className="quick-action-pill" onClick={() => setPage("paper-pdf")}>
                  <span>🖨️</span>
                  <div>
                    <b>অফলাইন PDF</b>
                    <small>A4 ২-কলাম প্রশ্নপত্র</small>
                  </div>
                </button>
              </div>

              {/* Pending Grading Alert Banner */}
              {pendingAttemptsCount > 0 && (
                <div className="pending-alert-banner">
                  <div className="alert-icon">⚠️</div>
                  <div style={{ flex: 1 }}>
                    <b>{pendingAttemptsCount}টি পরীক্ষার খাতা মূল্যায়নের অপেক্ষায় রয়েছে!</b>
                    <p style={{ margin: "2px 0 0", fontSize: "12px", color: "#85580a" }}>
                      শিক্ষার্থীরা উত্তরপত্র জমা দিয়েছে। নম্বর প্রদান ও ফলাফল প্রকাশ করতে এখনই খাতা দেখুন।
                    </p>
                  </div>
                  <button className="btn primary small" onClick={() => { setSubmissionTab("pending"); setPage("submissions"); }}>
                    এখনই খাতা মূল্যায়ন করুন →
                  </button>
                </div>
              )}

              {/* Actionable Stat Cards */}
              <div className="stats-grid">
                <div className="stat-card stat-clickable" onClick={() => setPage("students")}>
                  <div className="stat-top">
                    <span>👨‍🎓</span>
                    <span className="stat-jump-link">দেখুন →</span>
                  </div>
                  <small>মোট শিক্ষার্থী (Students)</small>
                  <strong>{students.length} জন</strong>
                </div>

                <div className="stat-card stat-clickable" onClick={() => setPage("question-bank")}>
                  <div className="stat-top">
                    <span>📚</span>
                    <span className="stat-jump-link">দেখুন →</span>
                  </div>
                  <small>সংরক্ষিত প্রশ্ন সেট (Question Sets)</small>
                  <strong>{templates.filter(t => !t.is_archived).length} টি</strong>
                </div>

                <div className="stat-card stat-clickable" onClick={() => setPage("scheduled")}>
                  <div className="stat-top">
                    <span>🗓️</span>
                    <span className="stat-jump-link">দেখুন →</span>
                  </div>
                  <small>নির্ধারিত পরীক্ষা (Scheduled)</small>
                  <strong>{scheduled.length} টি</strong>
                </div>

                <div className={`stat-card stat-clickable ${pendingAttemptsCount > 0 ? "stat-highlight" : ""}`} onClick={() => setPage("submissions")}>
                  <div className="stat-top">
                    <span>📝</span>
                    {pendingAttemptsCount > 0 ? <span className="badge-pill-danger">মূল্যায়ন বাকি!</span> : <span className="stat-jump-link">দেখুন →</span>}
                  </div>
                  <small>খাতা জমা (Pending / Total)</small>
                  <strong>{pendingAttemptsCount} / {attempts.length}</strong>
                </div>
              </div>

              <div className="dashboard-columns">
                {/* Recent Exams */}
                <section className="card">
                  <div className="section-head">
                    <div>
                      <h2>Recent Scheduled Exams (সাম্প্রতিক পরীক্ষা)</h2>
                      <p>শিক্ষার্থীদের জন্য নির্ধারিত সাম্প্রতিক ৫টি পরীক্ষা</p>
                    </div>
                    <button className="text-btn" onClick={() => setPage("scheduled")}>সবগুলো দেখুন →</button>
                  </div>
                  {scheduled.slice(0, 5).map(e => (
                    <div className="row-item" key={e.id}>
                      <div className="row-icon">📘</div>
                      <div className="row-main">
                        <b>{e.title}</b>
                        <small>{e.subject} · {new Date(e.starts_at).toLocaleString("bn-BD")}</small>
                      </div>
                      <span className="status-chip">{e.duration_minutes} মিনিট</span>
                    </div>
                  ))}
                  {scheduled.length === 0 && <p className="muted" style={{ padding: "15px 0" }}>এখনো কোনো পরীক্ষা নির্ধারিত হয়নি।</p>}
                </section>

                {/* Submissions Waiting for Review */}
                <section className="card">
                  <div className="section-head">
                    <div>
                      <h2>Recent Submissions (সাম্প্রতিক জমা হওয়া খাতা)</h2>
                      <p>পরীক্ষার্থীদের জমা দেওয়া সর্বশেষ উত্তরপত্র</p>
                    </div>
                    <button className="text-btn" onClick={() => setPage("submissions")}>সব মূল্যায়ন →</button>
                  </div>
                  {attempts.slice(0, 5).map(a => (
                    <div className="row-item" key={a.id}>
                      <div className="row-icon">✍️</div>
                      <div className="row-main">
                        <b>{a.student_name || "Student"}</b>
                        <small>{a.exam_title} · MCQ: {a.mcq_score}/{a.mcq_total}</small>
                      </div>
                      {a.graded_at ? (
                        <span className="status-chip" style={{ background: "#eaf7ee", color: "#18734c" }}>মূল্যায়িত</span>
                      ) : (
                        <button className="btn outline small" onClick={() => { openGrade(a); setPage("submissions"); }}>
                          খাতা দেখুন
                        </button>
                      )}
                    </div>
                  ))}
                  {attempts.length === 0 && <p className="muted" style={{ padding: "15px 0" }}>এখনো কোনো শিক্ষার্থী পরীক্ষা জমা দেয়নি।</p>}
                </section>
              </div>
            </>
          )}

          {/* ── STUDENTS MANAGEMENT PAGE ── */}
          {page === "students" && (
            <>
              <div className="page-heading">
                <div>
                  <h1>Student Management (শিক্ষার্থী ব্যবস্থাপনা)</h1>
                  <p>সকল শিক্ষার্থীর তালিকা, অ্যাক্সেস কোড তৈরি, পরিবর্তন ও মুছে ফেলার সহজ কন্ট্রোল।</p>
                </div>
                <div className="stat-counter-badge">
                  মোট শিক্ষার্থী: <b>{students.length} জন</b>
                </div>
              </div>

              {/* Just Created Access Code Banner */}
              {lastCreatedCode && (
                <div className="access-code-created-banner">
                  <div style={{ flex: 1 }}>
                    <span style={{ fontSize: "11px", textTransform: "uppercase", letterSpacing: "1px", color: "#18734c", fontWeight: 700 }}>
                      🎉 শিক্ষার্থী সফলভাবে যুক্ত হয়েছে!
                    </span>
                    <h3 style={{ margin: "4px 0 2px", color: "#11472e" }}>{lastCreatedCode.name}</h3>
                    <p style={{ margin: 0, fontSize: "13px", color: "#256345" }}>
                      শিক্ষার্থীর Access Code: <strong style={{ letterSpacing: "1px", background: "#fff", padding: "2px 8px", borderRadius: "6px" }}>{lastCreatedCode.code}</strong>
                    </p>
                  </div>
                  <div style={{ display: "flex", gap: "8px" }}>
                    <button className="btn primary small" onClick={() => copyToClipboard(lastCreatedCode.code, "Access Code")}>
                      📋 কোড কপি করুন
                    </button>
                    <button className="btn ghost small" onClick={() => setLastCreatedCode(null)}>
                      ✕ বন্ধ করুন
                    </button>
                  </div>
                </div>
              )}

              <div className="dashboard-columns">
                {/* Add Student Form */}
                <section className="card">
                  <div className="card-title-row">
                    <div className="section-icon">＋</div>
                    <div>
                      <h2>Add New Student (নতুন শিক্ষার্থী যোগ)</h2>
                      <p>শিক্ষার্থীর নাম, শ্রেণি ও লগইন Access Code দিয়ে যুক্ত করুন।</p>
                    </div>
                  </div>
                  <form className="form-stack" onSubmit={addStudent}>
                    <label>শিক্ষার্থীর পূর্ণ নাম *</label>
                    <input 
                      required 
                      value={newStudent.name} 
                      onChange={e => setNewStudent({ ...newStudent, name: e.target.value })} 
                      placeholder="যেমন: Fahmid Hossen Rahat" 
                    />
                    
                    <div className="two-cols">
                      <div>
                        <label>শ্রেণি / ব্যাচ (Class / Batch)</label>
                        <input 
                          value={newStudent.class_name} 
                          onChange={e => setNewStudent({ ...newStudent, class_name: e.target.value })} 
                          placeholder="যেমন: Class 9 / HSC-25" 
                        />
                      </div>
                      <div>
                        <label>রোল নম্বর (Roll No)</label>
                        <input 
                          value={newStudent.roll_no} 
                          onChange={e => setNewStudent({ ...newStudent, roll_no: e.target.value })} 
                          placeholder="যেমন: 101" 
                        />
                      </div>
                    </div>

                    <div style={{ marginTop: "6px" }}>
                      <div style={{ display: "flex", justifyContent: "space-between", alignItems: "center" }}>
                        <label style={{ margin: 0 }}>Access Code (কমপক্ষে ৬ অক্ষর) *</label>
                        <button 
                          type="button" 
                          className="text-btn" 
                          style={{ padding: "2px 6px", fontSize: "11px" }}
                          onClick={() => setNewStudent({ ...newStudent, access_code: generateAccessCode() })}
                        >
                          ⚡ Auto Generate
                        </button>
                      </div>
                      <input 
                        required 
                        minLength={6} 
                        value={newStudent.access_code} 
                        onChange={e => setNewStudent({ ...newStudent, access_code: e.target.value })} 
                        placeholder="যেমন: MSA-839201" 
                        style={{ marginTop: "5px" }}
                      />
                      <small style={{ color: "#78879e", fontSize: "11px" }}>
                        এই কোডটি শিক্ষার্থী লগইন করার সময় ব্যবহার করবে।
                      </small>
                    </div>

                    <div style={{ marginTop: "12px" }}>
                      <button className="btn primary full">
                        ＋ শিক্ষার্থী যোগ করুন (Add Student)
                      </button>
                    </div>
                  </form>
                </section>

                {/* Student List with Search & Filter */}
                <section className="card">
                  <div className="section-head">
                    <div>
                      <h2>Student List (শিক্ষার্থী তালিকা)</h2>
                      <p>ফিল্টার বা সার্চ করে শিক্ষার্থীদের তথ্য দেখুন ও ম্যানেজ করুন</p>
                    </div>
                    <span className="count-pill">{filteredStudents.length} জন</span>
                  </div>

                  {/* Filter Toolbar */}
                  <div className="admin-filter-bar">
                    <input 
                      type="text" 
                      placeholder="🔍 নাম, শ্রেণি বা রোল দিয়ে খুঁজুন..." 
                      value={studentSearch} 
                      onChange={e => setStudentSearch(e.target.value)} 
                    />
                    <select value={studentClassFilter} onChange={e => setStudentClassFilter(e.target.value)}>
                      <option value="">সকল শ্রেণি (All Classes)</option>
                      {uniqueClasses.map(c => <option key={c} value={c}>{c}</option>)}
                    </select>
                  </div>

                  <div className="student-scroll-list">
                    {filteredStudents.map(s => (
                      <div className="student-item-card" key={s.id}>
                        <div className="avatar">{(s.name || "S")[0]}</div>
                        <div className="student-card-details">
                          <b>{s.name}</b>
                          <small>
                            {s.class_name ? `Class: ${s.class_name}` : "সাধারণ শিক্ষার্থী"} · Roll: {s.roll_no || "—"}
                          </small>
                        </div>
                        <div className="student-card-actions">
                          <button 
                            className="btn outline small" 
                            title="তথ্য এডিট করুন"
                            onClick={() => setEditingStudent({ id: s.id, name: s.name, class_name: s.class_name || "", roll_no: s.roll_no || "" })}
                          >
                            ✏️ Edit
                          </button>
                          <button 
                            className="btn ghost small" 
                            title="নতুন Access Code সেট করুন"
                            onClick={() => setResetCodeModal({ id: s.id, name: s.name, newCode: generateAccessCode() })}
                          >
                            🔑 Reset Code
                          </button>
                          <button 
                            className="btn danger-outline small" 
                            title="মুছে ফেলুন"
                            onClick={() => deleteStudent(s)}
                          >
                            🗑️
                          </button>
                        </div>
                      </div>
                    ))}
                    {filteredStudents.length === 0 && (
                      <div className="empty-state">কোনো শিক্ষার্থী পাওয়া যায়নি।</div>
                    )}
                  </div>
                </section>
              </div>

              {/* Edit Student Modal */}
              {editingStudent && (
                <div className="modal-overlay">
                  <div className="modal-card">
                    <div className="section-head">
                      <div>
                        <h2>Edit Student Information</h2>
                        <p>{editingStudent.name}-এর তথ্য পরিবর্তন করুন</p>
                      </div>
                      <button className="text-btn" onClick={() => setEditingStudent(null)}>✕</button>
                    </div>
                    <form className="form-stack" onSubmit={updateStudent}>
                      <label>নাম *</label>
                      <input 
                        required 
                        value={editingStudent.name} 
                        onChange={e => setEditingStudent({ ...editingStudent, name: e.target.value })} 
                      />
                      <div className="two-cols">
                        <div>
                          <label>শ্রেণি (Class)</label>
                          <input 
                            value={editingStudent.class_name} 
                            onChange={e => setEditingStudent({ ...editingStudent, class_name: e.target.value })} 
                          />
                        </div>
                        <div>
                          <label>রোল (Roll)</label>
                          <input 
                            value={editingStudent.roll_no} 
                            onChange={e => setEditingStudent({ ...editingStudent, roll_no: e.target.value })} 
                          />
                        </div>
                      </div>
                      <div style={{ display: "flex", gap: "10px", marginTop: "16px" }}>
                        <button className="btn primary full">সংরক্ষণ করুন (Save Changes)</button>
                        <button type="button" className="btn ghost" onClick={() => setEditingStudent(null)}>বাতিল</button>
                      </div>
                    </form>
                  </div>
                </div>
              )}

              {/* Reset Code Modal */}
              {resetCodeModal && (
                <div className="modal-overlay">
                  <div className="modal-card">
                    <div className="section-head">
                      <div>
                        <h2>Reset Access Code</h2>
                        <p>{resetCodeModal.name}-এর জন্য নতুন পাসকোড সেট করুন</p>
                      </div>
                      <button className="text-btn" onClick={() => setResetCodeModal(null)}>✕</button>
                    </div>
                    <form className="form-stack" onSubmit={saveResetCode}>
                      <div style={{ display: "flex", justifyContent: "space-between", alignItems: "center" }}>
                        <label style={{ margin: 0 }}>নতুন Access Code *</label>
                        <button 
                          type="button" 
                          className="text-btn" 
                          style={{ padding: "2px", fontSize: "11px" }}
                          onClick={() => setResetCodeModal({ ...resetCodeModal, newCode: generateAccessCode() })}
                        >
                          ⚡ Random Generate
                        </button>
                      </div>
                      <input 
                        required 
                        minLength={6} 
                        value={resetCodeModal.newCode} 
                        onChange={e => setResetCodeModal({ ...resetCodeModal, newCode: e.target.value })} 
                      />
                      <small style={{ color: "#78879e" }}>সেভ করার পর এই কোডটি শিক্ষার্থীকে পাঠিয়ে দিন।</small>
                      <div style={{ display: "flex", gap: "10px", marginTop: "16px" }}>
                        <button className="btn primary full">নতুন কোড সেভ করুন</button>
                        <button type="button" className="btn ghost" onClick={() => setResetCodeModal(null)}>বাতিল</button>
                      </div>
                    </form>
                  </div>
                </div>
              )}
            </>
          )}

          {/* ── TUITION TRACKER PAGE ── */}
          {page === "tuition" && (
            <>
              <div className="page-heading">
                <div>
                  <h1>Tuition Attendance Tracker (টিউশন হাজিরা)</h1>
                  <p>বাসায় গিয়ে পড়ানোর দিনগুলো (সপ্তাহে ৩ দিন / মাসে ১২ দিন) রেকর্ড করুন—শিক্ষার্থী তার ড্যাশবোর্ডে দেখতে পাবে।</p>
                </div>
                <div style={{ display: "flex", alignItems: "center", gap: "8px" }}>
                  <label style={{ margin: 0, fontSize: "12px" }}>মাস:</label>
                  <input 
                    type="month" 
                    value={tuitionMonthFilter} 
                    onChange={e => setTuitionMonthFilter(e.target.value)} 
                    style={{ width: "auto", padding: "8px 12px" }}
                  />
                </div>
              </div>

              <div className="dashboard-columns">
                {/* Date-wise Checkbox Attendance Form */}
                <section className="card">
                  <div className="card-title-row">
                    <div className="section-icon">📅</div>
                    <div>
                      <h2>তারিখ অনুযায়ী হাজিরা (Attendance)</h2>
                      <p>তারিখ বেছে নিয়ে আজ কোন কোন শিক্ষার্থীকে পড়িয়েছেন তা টিক দিন।</p>
                    </div>
                  </div>
                  <form className="form-stack" onSubmit={saveDateAttendance}>
                    <div style={{ display: "flex", gap: "10px", alignItems: "flex-end", flexWrap: "wrap" }}>
                      <div style={{ flex: 1, minWidth: "170px" }}>
                        <label>তারিখ নির্বাচন করুন *</label>
                        <input 
                          type="date" 
                          required 
                          value={tuitionAttendanceDate} 
                          onChange={e => setTuitionAttendanceDate(e.target.value)} 
                        />
                      </div>
                      <button
                        type="button"
                        className="btn outline small"
                        onClick={() => setTuitionAttendanceDate(new Date().toISOString().slice(0, 10))}
                      >
                        আজকের তারিখ
                      </button>
                    </div>

                    <label>কী পড়ানো হয়েছে / টপিক (ঐচ্ছিক)</label>
                    <input 
                      type="text" 
                      value={tuitionAttendanceTopic} 
                      onChange={e => setTuitionAttendanceTopic(e.target.value)} 
                      placeholder="যেমন: Physics Chapter 2 - Vector" 
                    />

                    <div className="tuition-check-header">
                      <span style={{ fontSize: "13px", fontWeight: 700, color: "#1e3a63" }}>
                        শিক্ষার্থী তালিকা ({tuitionSelectedIds.length} / {students.length} জন সিলেক্টেড)
                      </span>
                      {students.length > 0 && (
                        <button
                          type="button"
                          className="text-btn"
                          style={{ fontSize: "12px", padding: "2px 6px" }}
                          onClick={() => {
                            if (tuitionSelectedIds.length === students.length) {
                              setTuitionSelectedIds([]);
                            } else {
                              setTuitionSelectedIds(students.map(s => s.id));
                            }
                          }}
                        >
                          {tuitionSelectedIds.length === students.length ? "সব বাদ দিন" : "সবাই সিলেক্ট করুন"}
                        </button>
                      )}
                    </div>

                    <div className="tuition-check-list">
                      {students.map(s => {
                        const checked = tuitionSelectedIds.includes(s.id);
                        const alreadySaved = adminTuitionSessions.some(
                          ts => ts.student_id === s.id && ts.session_date === tuitionAttendanceDate
                        );
                        return (
                          <label
                            key={s.id}
                            className={`tuition-check-item ${checked ? "checked" : ""}`}
                          >
                            <input
                              type="checkbox"
                              checked={checked}
                              onChange={() => toggleTuitionStudent(s.id)}
                            />
                            <div className="tuition-check-info">
                              <b>{s.name}</b>
                              {s.class_name && <small>{s.class_name}</small>}
                            </div>
                            {alreadySaved && (
                              <span className="badge-pill-success" style={{ fontSize: "11px" }}>✓ সেভড</span>
                            )}
                          </label>
                        );
                      })}
                      {students.length === 0 && (
                        <div className="empty-state">কোনো শিক্ষার্থী নেই।</div>
                      )}
                    </div>

                    <div style={{ marginTop: "10px" }}>
                      <button className="btn primary full" disabled={tuitionSaving || students.length === 0}>
                        {tuitionSaving
                          ? "সেভ হচ্ছে..."
                          : `✓ হাজিরা সেভ করুন (${tuitionSelectedIds.length} জন)`}
                      </button>
                    </div>
                  </form>
                </section>

                {/* Monthly Student Summary */}
                <section className="card">
                  <div className="section-head">
                    <div>
                      <h2>মাসিক হিসাব ({tuitionMonthFilter})</h2>
                      <p>১ ক্লিকেই আজকের হাজিরা মার্ক করুন</p>
                    </div>
                    <span className="count-pill">{students.length} জন</span>
                  </div>

                  <div className="student-scroll-list" style={{ marginTop: "14px" }}>
                    {students.map(s => {
                      const sMonthSessions = adminTuitionSessions.filter(
                        ts => ts.student_id === s.id && ts.session_date && ts.session_date.startsWith(tuitionMonthFilter)
                      );
                      const todayStr = new Date().toISOString().slice(0, 10);
                      const markedToday = adminTuitionSessions.some(
                        ts => ts.student_id === s.id && ts.session_date === todayStr
                      );
                      const target = Number(s.monthly_target || 12);
                      const pct = Math.min(100, Math.round((sMonthSessions.length / target) * 100));

                      return (
                        <div className="tuition-admin-student-card" key={s.id}>
                          <div style={{ flex: 1, minWidth: "200px" }}>
                            <div style={{ display: "flex", justifyContent: "space-between", alignItems: "center", gap: "8px" }}>
                              <b>{s.name}</b>
                              <span className={sMonthSessions.length >= target ? "badge-pill-success" : "meta-pill"}>
                                {sMonthSessions.length} / {target} দিন
                              </span>
                            </div>
                            <div className="tuition-progress-track" style={{ height: "6px", margin: "8px 0 6px" }}>
                              <div className="tuition-progress-fill" style={{ width: `${pct}%` }} />
                            </div>
                            <div style={{ display: "flex", alignItems: "center", gap: "6px", flexWrap: "wrap" }}>
                              <small style={{ color: "#718096", fontSize: "11px" }}>মাসিক টার্গেট:</small>
                              {[12, 16].map(val => (
                                <button
                                  key={val}
                                  type="button"
                                  className={`chip-btn ${target === val ? "active" : ""}`}
                                  style={{ padding: "2px 8px", fontSize: "11px" }}
                                  onClick={() => updateStudentMonthlyTarget(s.id, val)}
                                >
                                  {val} দিন
                                </button>
                              ))}
                              <button
                                type="button"
                                className={`chip-btn ${target !== 12 && target !== 16 ? "active" : ""}`}
                                style={{ padding: "2px 8px", fontSize: "11px" }}
                                onClick={() => {
                                  const custom = prompt(`${s.name}-এর মাসিক ক্লাস টার্গেট লিখুন (১-৩১):`, String(target));
                                  if (custom !== null && custom.trim() !== "") updateStudentMonthlyTarget(s.id, custom);
                                }}
                              >
                                ✏️ {target !== 12 && target !== 16 ? `${target} দিন` : "Custom"}
                              </button>
                            </div>
                          </div>
                          <div style={{ display: "flex", gap: "6px", flexShrink: 0 }}>
                            <button 
                              className={`btn small ${markedToday ? "ghost" : "primary"}`}
                              disabled={markedToday}
                              onClick={() => quickMarkToday(s.id, s.name)}
                            >
                              {markedToday ? "✓ আজ সম্পন্ন" : "⚡ + আজকের ক্লাস"}
                            </button>
                            <button 
                              className="btn outline small"
                              onClick={() => setTuitionStudentFilter(tuitionStudentFilter === s.id ? "" : s.id)}
                            >
                              {tuitionStudentFilter === s.id ? "সব দেখুন" : "তারিখ দেখুন"}
                            </button>
                          </div>
                        </div>
                      );
                    })}
                    {students.length === 0 && <div className="empty-state">কোনো শিক্ষার্থী নেই।</div>}
                  </div>
                </section>
              </div>

              {/* Tuition History Table */}
              <section className="card" style={{ marginTop: "18px" }}>
                <div className="section-head">
                  <div>
                    <h2>পড়ানোর তারিখসমূহ ({tuitionMonthFilter})</h2>
                    <p>মাসের সব ক্লাসের বিস্তারিত তালিকা</p>
                  </div>
                  <select 
                    value={tuitionStudentFilter} 
                    onChange={e => setTuitionStudentFilter(e.target.value)}
                    style={{ width: "auto", minWidth: "200px", padding: "8px 12px" }}
                  >
                    <option value="">সকল শিক্ষার্থী</option>
                    {students.map(s => <option key={s.id} value={s.id}>{s.name}</option>)}
                  </select>
                </div>

                <div className="table-scroll" style={{ marginTop: "12px" }}>
                  <table className="admin-table">
                    <thead>
                      <tr>
                        <th>DATE & DAY</th>
                        <th>STUDENT</th>
                        <th>TOPIC / NOTE</th>
                        <th>ACTION</th>
                      </tr>
                    </thead>
                    <tbody>
                      {adminTuitionSessions
                        .filter(ts => ts.session_date && ts.session_date.startsWith(tuitionMonthFilter))
                        .filter(ts => !tuitionStudentFilter || ts.student_id === tuitionStudentFilter)
                        .map(ts => (
                          <tr key={ts.id}>
                            <td>
                              <b>
                                {new Date(ts.session_date + "T00:00:00").toLocaleDateString("bn-BD", {
                                  weekday: "short",
                                  day: "numeric",
                                  month: "short",
                                  year: "numeric"
                                })}
                              </b>
                            </td>
                            <td>
                              <b>{ts.student_name}</b>
                              <small>{ts.class_name || ""}</small>
                            </td>
                            <td>{ts.topic || <span className="muted">—</span>}</td>
                            <td>
                              <button className="btn danger-outline small" onClick={() => deleteTuitionSession(ts.id)}>
                                🗑️ মুছুন
                              </button>
                            </td>
                          </tr>
                        ))}
                    </tbody>
                  </table>
                </div>
                {adminTuitionSessions
                  .filter(ts => ts.session_date && ts.session_date.startsWith(tuitionMonthFilter))
                  .filter(ts => !tuitionStudentFilter || ts.student_id === tuitionStudentFilter).length === 0 && (
                  <div className="empty-state" style={{ marginTop: "12px" }}>এই মাসে কোনো ক্লাস রেকর্ড করা নেই।</div>
                )}
              </section>
            </>
          )}

          {/* ── TUITION FEES / PAYMENTS PAGE ── */}
          {page === "payments" && (() => {
            const monthPayments = adminPayments.filter(p => p.payment_month === paymentMonthFilter);
            const monthTotal = monthPayments.reduce((sum, p) => sum + Number(p.amount || 0), 0);
            const allTimeTotal = adminPayments.reduce((sum, p) => sum + Number(p.amount || 0), 0);
            const paidStudentsCount = new Set(monthPayments.map(p => p.student_id)).size;

            return (
              <>
                <div className="page-heading">
                  <div>
                    <h1>Tuition Fees & Income (বেতন ও আয় হিসাব)</h1>
                    <p>কার কাছ থেকে কোন মাসে কত টাকা টিউশন বেতন পেলেন তা সহজেই ট্র্যাক করুন।</p>
                  </div>
                  <div style={{ display: "flex", alignItems: "center", gap: "8px" }}>
                    <label style={{ margin: 0, fontSize: "12px" }}>মাস:</label>
                    <input
                      type="month"
                      value={paymentMonthFilter}
                      onChange={e => setPaymentMonthFilter(e.target.value)}
                      style={{ width: "auto", padding: "8px 12px" }}
                    />
                  </div>
                </div>

                {/* Summary Stat Cards */}
                <div className="stats-grid" style={{ gridTemplateColumns: "repeat(auto-fit, minmax(210px, 1fr))", marginBottom: "20px" }}>
                  <div className="stat-card">
                    <div className="stat-top"><span>💵</span><span className="badge-pill-success">{paymentMonthFilter}</span></div>
                    <small>এই মাসের মোট প্রাপ্ত বেতন</small>
                    <strong>৳ {monthTotal.toLocaleString("en-US")}</strong>
                  </div>
                  <div className="stat-card">
                    <div className="stat-top"><span>👨‍🎓</span><span className="stat-jump-link">{paidStudentsCount} / {students.length} জন</span></div>
                    <small>বেতন পরিশোধ করেছেন</small>
                    <strong>{paidStudentsCount} জন</strong>
                  </div>
                  <div className="stat-card">
                    <div className="stat-top"><span>🏦</span><span className="stat-jump-link">All Time</span></div>
                    <small>সর্বমোট সংগৃহীত আয়</small>
                    <strong>৳ {allTimeTotal.toLocaleString("en-US")}</strong>
                  </div>
                </div>

                <div className="dashboard-columns">
                  {/* Add Payment Form */}
                  <section className="card">
                    <div className="card-title-row">
                      <div className="section-icon">💰</div>
                      <div>
                        <h2>বেতন গ্রহণ করুন (Record Fee)</h2>
                        <p>শিক্ষার্থী, টাকার পরিমাণ ও মাস লিখে সেভ করুন।</p>
                      </div>
                    </div>
                    <form className="form-stack" onSubmit={addTuitionPayment}>
                      <label>শিক্ষার্থী নির্বাচন করুন *</label>
                      <select
                        required
                        value={paymentForm.student_id}
                        onChange={e => setPaymentForm({ ...paymentForm, student_id: e.target.value })}
                      >
                        <option value="">শিক্ষার্থী বাছাই করুন...</option>
                        {students.map(s => (
                          <option key={s.id} value={s.id}>
                            {s.name} {s.class_name ? `(${s.class_name})` : ""}
                          </option>
                        ))}
                      </select>

                      <label>টাকার পরিমাণ (৳) *</label>
                      <input
                        type="number"
                        min="1"
                        step="any"
                        required
                        value={paymentForm.amount}
                        onChange={e => setPaymentForm({ ...paymentForm, amount: e.target.value })}
                        placeholder="যেমন: 3000"
                      />
                      <div className="quick-duration-chips">
                        {[1500, 2000, 2500, 3000, 4000, 5000].map(amt => (
                          <button
                            key={amt}
                            type="button"
                            className={`chip-btn ${Number(paymentForm.amount) === amt ? "active" : ""}`}
                            onClick={() => setPaymentForm({ ...paymentForm, amount: String(amt) })}
                          >
                            ৳{amt}
                          </button>
                        ))}
                      </div>

                      <div className="two-cols" style={{ marginTop: "6px" }}>
                        <div>
                          <label>কোন মাসের বেতন *</label>
                          <input
                            type="month"
                            required
                            value={paymentForm.payment_month}
                            onChange={e => setPaymentForm({ ...paymentForm, payment_month: e.target.value })}
                          />
                        </div>
                        <div>
                          <label>পরিশোধের তারিখ *</label>
                          <input
                            type="date"
                            required
                            value={paymentForm.paid_date}
                            onChange={e => setPaymentForm({ ...paymentForm, paid_date: e.target.value })}
                          />
                        </div>
                      </div>

                      <label>পেমেন্ট মাধ্যম</label>
                      <select
                        value={paymentForm.payment_method}
                        onChange={e => setPaymentForm({ ...paymentForm, payment_method: e.target.value })}
                      >
                        <option value="Cash">💵 Cash (নগদ)</option>
                        <option value="bKash">📱 bKash</option>
                        <option value="Nagad">📱 Nagad</option>
                        <option value="Rocket">📱 Rocket</option>
                        <option value="Bank">🏦 Bank Transfer</option>
                      </select>

                      <label>নোট / মন্তব্য (ঐচ্ছিক)</label>
                      <input
                        type="text"
                        value={paymentForm.note}
                        onChange={e => setPaymentForm({ ...paymentForm, note: e.target.value })}
                        placeholder="যেমন: আংশিক / সম্পূর্ণ পরিশোধ"
                      />

                      <div style={{ marginTop: "10px" }}>
                        <button className="btn primary full">✓ বেতন সেভ করুন (Save Payment)</button>
                      </div>
                    </form>
                  </section>

                  {/* Student-wise Monthly Fee Status */}
                  <section className="card">
                    <div className="section-head">
                      <div>
                        <h2>শিক্ষার্থীভিত্তিক হিসাব ({paymentMonthFilter})</h2>
                        <p>কে কত টাকা দিয়েছেন ও কার বাকি আছে</p>
                      </div>
                      <span className="count-pill">{students.length} জন</span>
                    </div>

                    <div className="student-scroll-list" style={{ marginTop: "14px" }}>
                      {students.map(s => {
                        const sMonthPaid = monthPayments
                          .filter(p => p.student_id === s.id)
                          .reduce((sum, p) => sum + Number(p.amount || 0), 0);
                        const sTotalPaid = adminPayments
                          .filter(p => p.student_id === s.id)
                          .reduce((sum, p) => sum + Number(p.amount || 0), 0);

                        return (
                          <div className="tuition-admin-student-card" key={s.id}>
                            <div style={{ flex: 1, minWidth: "180px" }}>
                              <div style={{ display: "flex", alignItems: "center", gap: "8px", flexWrap: "wrap" }}>
                                <b>{s.name}</b>
                                {sMonthPaid > 0 ? (
                                  <span className="badge-pill-success">✓ ৳{sMonthPaid.toLocaleString("en-US")}</span>
                                ) : (
                                  <span className="badge-pill-warning">পরিশোধ হয়নি</span>
                                )}
                              </div>
                              <small style={{ color: "#64748b", fontSize: "11px" }}>
                                {s.class_name || "Student"} · সর্বমোট প্রাপ্ত: ৳{sTotalPaid.toLocaleString("en-US")}
                              </small>
                            </div>
                            <div style={{ display: "flex", gap: "6px" }}>
                              <button
                                type="button"
                                className="btn outline small"
                                onClick={() => setPaymentForm(prev => ({
                                  ...prev,
                                  student_id: s.id,
                                  payment_month: paymentMonthFilter
                                }))}
                              >
                                ＋ বেতন লিখুন
                              </button>
                              <button
                                type="button"
                                className="btn ghost small"
                                onClick={() => setPaymentStudentFilter(paymentStudentFilter === s.id ? "" : s.id)}
                              >
                                {paymentStudentFilter === s.id ? "সব দেখুন" : "ইতিহাস"}
                              </button>
                            </div>
                          </div>
                        );
                      })}
                      {students.length === 0 && <div className="empty-state">কোনো শিক্ষার্থী নেই।</div>}
                    </div>
                  </section>
                </div>

                {/* Payment History Table */}
                <section className="card" style={{ marginTop: "18px" }}>
                  <div className="section-head">
                    <div>
                      <h2>পেমেন্ট ইতিহাস (Payment History)</h2>
                      <p>সকল প্রাপ্ত বেতনের বিস্তারিত তালিকা</p>
                    </div>
                    <select
                      value={paymentStudentFilter}
                      onChange={e => setPaymentStudentFilter(e.target.value)}
                      style={{ width: "auto", minWidth: "200px", padding: "8px 12px" }}
                    >
                      <option value="">সকল শিক্ষার্থী</option>
                      {students.map(s => <option key={s.id} value={s.id}>{s.name}</option>)}
                    </select>
                  </div>

                  <div className="table-scroll" style={{ marginTop: "12px" }}>
                    <table className="admin-table">
                      <thead>
                        <tr>
                          <th>PAID DATE</th>
                          <th>STUDENT</th>
                          <th>MONTH</th>
                          <th>METHOD</th>
                          <th>AMOUNT</th>
                          <th>NOTE</th>
                          <th>ACTION</th>
                        </tr>
                      </thead>
                      <tbody>
                        {adminPayments
                          .filter(p => !paymentStudentFilter || p.student_id === paymentStudentFilter)
                          .map(p => (
                            <tr key={p.id}>
                              <td><b>{new Date(p.paid_date + "T00:00:00").toLocaleDateString("bn-BD")}</b></td>
                              <td>
                                <b>{p.student_name}</b>
                                <small>{p.class_name || ""}</small>
                              </td>
                              <td><span className="meta-pill">{p.payment_month}</span></td>
                              <td>{p.payment_method}</td>
                              <td><b style={{ color: "#15803d" }}>৳ {Number(p.amount).toLocaleString("en-US")}</b></td>
                              <td>{p.note || <span className="muted">—</span>}</td>
                              <td>
                                <button className="btn danger-outline small" onClick={() => deleteTuitionPayment(p.id)}>
                                  🗑️ মুছুন
                                </button>
                              </td>
                            </tr>
                          ))}
                      </tbody>
                    </table>
                  </div>
                  {adminPayments.filter(p => !paymentStudentFilter || p.student_id === paymentStudentFilter).length === 0 && (
                    <div className="empty-state" style={{ marginTop: "12px" }}>এখনো কোনো বেতন রেকর্ড করা হয়নি।</div>
                  )}
                </section>
              </>
            );
          })()}

          {/* ── CHAPTER PROGRESS & SYLLABUS TRACKER PAGE ── */}
          {page === "chapter-tracker" && (() => {
            const report = buildChapterProgressReport(syllabus, templates, trackerIncludeArchived);
            const q = trackerSearch.trim().toLowerCase();

            const filteredSubjects = report.subjects
              .filter(sub => !trackerSubjectFilter || sub.subject === trackerSubjectFilter)
              .map(sub => {
                const subMatches = !q || sub.subject.toLowerCase().includes(q);
                const visibleChapters = sub.chapters.filter(ch => {
                  const matchesSearch = subMatches || ch.name.toLowerCase().includes(q);
                  const matchesStatus =
                    trackerStatusFilter === "all" ||
                    (trackerStatusFilter === "completed" && ch.isDone) ||
                    (trackerStatusFilter === "remaining" && !ch.isDone);
                  return matchesSearch && matchesStatus;
                });
                return { ...sub, visibleChapters };
              })
              .filter(sub => sub.visibleChapters.length > 0);

            const toggleSubjectCollapse = id => {
              setTrackerCollapsedSubjects(prev => ({ ...prev, [id]: !prev[id] }));
            };

            const jumpToCreateForChapter = (subjectName, chapterName) => {
              setTemplate({
                title: `${subjectName} - ${chapterName}`,
                subject: subjectName,
                chapter_name: chapterName,
                description: "",
                total_marks: 10
              });
              setPage("question-bank");
              notify(`"${subjectName} · ${chapterName}" এর জন্য নতুন সেট ফর্ম প্রস্তুত করা হয়েছে।`);
            };

            const jumpToOpenSet = templateId => {
              openTemplate(templateId);
              setPage("question-bank");
            };

            return (
              <>
                <div className="page-heading">
                  <div>
                    <h1>Chapter & Question Progress Tracker (অধ্যায় ও প্রশ্ন ট্র্যাকার)</h1>
                    <p>কোন বিষয়ের কোন অধ্যায়ের কতগুলো প্রশ্ন তৈরি হয়েছে এবং কোন অধ্যায়গুলো এখনো বাকি আছে তা এক নজরে দেখুন।</p>
                  </div>
                  <div style={{ display: "flex", gap: "8px", flexWrap: "wrap" }}>
                    <button
                      type="button"
                      className="btn outline small"
                      onClick={resetDefaultSyllabus}
                      title="ডিফল্ট HSC বিজ্ঞান সিলেবাস পুনরুদ্ধার করুন"
                    >
                      ↺ ডিফল্ট সিলেবাস
                    </button>
                    <button
                      type="button"
                      className="btn primary"
                      onClick={() => {
                        setSyllabusFormSubject("");
                        setSyllabusFormChapters("");
                        setShowSyllabusModal(true);
                      }}
                    >
                      ＋ Subject / Chapter যোগ করুন
                    </button>
                  </div>
                </div>

                {/* Summary KPI Cards */}
                <div className="tracker-kpi-grid">
                  <div className="tracker-kpi-card">
                    <span className="kpi-icon kpi-blue">📘</span>
                    <div>
                      <small>মোট বিষয় (Subjects)</small>
                      <strong>{report.summary.totalSubjects} টি</strong>
                    </div>
                  </div>
                  <div className="tracker-kpi-card">
                    <span className="kpi-icon kpi-slate">📑</span>
                    <div>
                      <small>মোট অধ্যায় (Chapters)</small>
                      <strong>{report.summary.totalChapters} টি</strong>
                    </div>
                  </div>
                  <div className="tracker-kpi-card">
                    <span className="kpi-icon kpi-green">✅</span>
                    <div>
                      <small>প্রশ্ন তৈরি হয়েছে</small>
                      <strong style={{ color: "#15803d" }}>{report.summary.completedChapters} টি অধ্যায়</strong>
                    </div>
                  </div>
                  <div className="tracker-kpi-card">
                    <span className="kpi-icon kpi-amber">⏳</span>
                    <div>
                      <small>অধ্যায় বাকি আছে</small>
                      <strong style={{ color: "#b45309" }}>{report.summary.remainingChapters} টি অধ্যায়</strong>
                    </div>
                  </div>
                  <div className="tracker-kpi-card">
                    <span className="kpi-icon kpi-purple">❓</span>
                    <div>
                      <small>মোট তৈরি প্রশ্ন</small>
                      <strong style={{ color: "#4338ca" }}>{report.summary.totalQuestions} টি</strong>
                    </div>
                  </div>
                </div>

                {/* Overall Progress Bar */}
                <section className="card tracker-overall-card">
                  <div className="tracker-overall-head">
                    <div>
                      <b>সামগ্রিক সিলেবাস অগ্রগতি (Overall Syllabus Coverage)</b>
                      <small>
                        {report.summary.totalChapters}টি অধ্যায়ের মধ্যে {report.summary.completedChapters}টি অধ্যায়ে প্রশ্ন তৈরি সম্পন্ন হয়েছে ({report.summary.remainingChapters}টি বাকি)
                      </small>
                    </div>
                    <span className="tracker-pct-badge">{report.summary.overallPct}%</span>
                  </div>
                  <div className="tracker-progress-track">
                    <div
                      className="tracker-progress-fill"
                      style={{ width: `${report.summary.overallPct}%` }}
                    />
                  </div>
                </section>

                {/* Filter & Search Toolbar */}
                <section className="card tracker-toolbar-card">
                  <div className="tracker-toolbar">
                    <input
                      type="text"
                      className="tracker-search-input"
                      value={trackerSearch}
                      onChange={e => setTrackerSearch(e.target.value)}
                      placeholder="🔍 বিষয় বা অধ্যায়ের নাম দিয়ে খুঁজুন..."
                    />
                    <select
                      className="tracker-subject-select"
                      value={trackerSubjectFilter}
                      onChange={e => setTrackerSubjectFilter(e.target.value)}
                    >
                      <option value="">সকল বিষয় (All Subjects)</option>
                      {report.subjects.map(s => (
                        <option key={s.id} value={s.subject}>{s.subject}</option>
                      ))}
                    </select>
                    <div className="tracker-status-tabs">
                      <button
                        type="button"
                        className={`tab-btn ${trackerStatusFilter === "all" ? "active" : ""}`}
                        onClick={() => setTrackerStatusFilter("all")}
                      >
                        সকল ({report.summary.totalChapters})
                      </button>
                      <button
                        type="button"
                        className={`tab-btn ${trackerStatusFilter === "completed" ? "active" : ""}`}
                        onClick={() => setTrackerStatusFilter("completed")}
                      >
                        ✅ তৈরি হয়েছে ({report.summary.completedChapters})
                      </button>
                      <button
                        type="button"
                        className={`tab-btn ${trackerStatusFilter === "remaining" ? "active" : ""}`}
                        onClick={() => setTrackerStatusFilter("remaining")}
                      >
                        ⏳ বাকি আছে ({report.summary.remainingChapters})
                      </button>
                    </div>
                    <label className="tracker-archived-check">
                      <input
                        type="checkbox"
                        checked={trackerIncludeArchived}
                        onChange={e => setTrackerIncludeArchived(e.target.checked)}
                      />
                      Archived সেটসহ
                    </label>
                  </div>
                </section>

                {/* Subject-wise Chapter Breakdown */}
                <div className="tracker-subject-list">
                  {filteredSubjects.map(sub => {
                    const isCollapsed = !!trackerCollapsedSubjects[sub.id];
                    return (
                      <section className="card tracker-subject-card" key={sub.id}>
                        <div className="tracker-subject-header">
                          <div
                            className="tracker-subject-title-area"
                            onClick={() => toggleSubjectCollapse(sub.id)}
                          >
                            <span className="tracker-collapse-caret">{isCollapsed ? "▶" : "▼"}</span>
                            <div>
                              <div style={{ display: "flex", alignItems: "center", gap: "8px", flexWrap: "wrap" }}>
                                <h2>{sub.subject}</h2>
                                {!sub.inSyllabus && (
                                  <span className="tracker-extra-badge">প্রশ্ন ব্যাংক থেকে প্রাপ্ত</span>
                                )}
                              </div>
                              <small>
                                মোট {sub.totalChapters}টি অধ্যায় · ✅ তৈরি: {sub.completedChapters} · ⏳ বাকি: {sub.remainingChapters} · ❓ মোট প্রশ্ন: {sub.totalQuestions}টি
                              </small>
                            </div>
                          </div>

                          <div className="tracker-subject-right">
                            <div className="tracker-mini-progress">
                              <div className="tracker-mini-labels">
                                <span>{sub.completedChapters}/{sub.totalChapters} অধ্যায়</span>
                                <b>{sub.progressPct}%</b>
                              </div>
                              <div className="tracker-progress-track small">
                                <div
                                  className={`tracker-progress-fill ${sub.progressPct === 100 ? "complete" : ""}`}
                                  style={{ width: `${sub.progressPct}%` }}
                                />
                              </div>
                            </div>
                            {sub.inSyllabus && (
                              <div className="tracker-subject-actions">
                                <button
                                  type="button"
                                  className="btn outline small"
                                  title="এই বিষয়ে নতুন অধ্যায় যোগ করুন"
                                  onClick={() => {
                                    setSyllabusFormSubject(sub.subject);
                                    setSyllabusFormChapters("");
                                    setShowSyllabusModal(true);
                                  }}
                                >
                                  ＋ অধ্যায়
                                </button>
                                <button
                                  type="button"
                                  className="btn ghost small"
                                  title="ট্র্যাকার থেকে বিষয়টি সরান"
                                  onClick={() => removeSyllabusSubject(sub.id)}
                                >
                                  🗑️
                                </button>
                              </div>
                            )}
                          </div>
                        </div>

                        {!isCollapsed && (
                          <div className="table-scroll" style={{ marginTop: "14px" }}>
                            <table className="admin-table tracker-table">
                              <thead>
                                <tr>
                                  <th style={{ width: "48px" }}>#</th>
                                  <th>অধ্যায়ের নাম (Chapter)</th>
                                  <th style={{ width: "135px" }}>স্ট্যাটাস</th>
                                  <th style={{ width: "140px" }}>প্রশ্ন সংখ্যা</th>
                                  <th>তৈরিকৃত সেটসমূহ (Question Sets)</th>
                                  <th style={{ width: "155px", textAlign: "right" }}>অ্যাকশন</th>
                                </tr>
                              </thead>
                              <tbody>
                                {sub.visibleChapters.map(ch => (
                                  <tr key={`${sub.id}-${ch.name}`} className={ch.isDone ? "tracker-row-done" : "tracker-row-pending"}>
                                    <td style={{ color: "#64748b", fontWeight: 700 }}>{ch.index}</td>
                                    <td>
                                      <b style={{ fontSize: "13px", color: "#1e293b" }}>{ch.name}</b>
                                      {ch.isExtra && (
                                        <small style={{ color: "#64748b" }}>প্রশ্ন ব্যাংকে যুক্ত অতিরিক্ত অধ্যায়</small>
                                      )}
                                    </td>
                                    <td>
                                      {ch.isDone ? (
                                        <span className="tracker-status-pill done">✅ তৈরি হয়েছে</span>
                                      ) : (
                                        <span className="tracker-status-pill pending">⏳ বাকি আছে</span>
                                      )}
                                    </td>
                                    <td>
                                      {ch.isDone ? (
                                        <div>
                                          <b style={{ color: "#15803d", fontSize: "14px" }}>{ch.questionCount} টি প্রশ্ন</b>
                                          <small>{ch.sets.length}টি সেট · {ch.totalMarks} নম্বর</small>
                                        </div>
                                      ) : (
                                        <span style={{ color: "#94a3b8", fontSize: "12px" }}>০ টি প্রশ্ন</span>
                                      )}
                                    </td>
                                    <td>
                                      {ch.sets.length > 0 ? (
                                        <div className="tracker-set-chips">
                                          {ch.sets.map(st => (
                                            <button
                                              type="button"
                                              key={st.id}
                                              className="tracker-set-chip"
                                              title="প্রশ্ন এডিট করতে ক্লিক করুন"
                                              onClick={() => jumpToOpenSet(st.id)}
                                            >
                                              <span>{st.title}</span>
                                              <b>{st.question_count || 0}</b>
                                            </button>
                                          ))}
                                        </div>
                                      ) : (
                                        <span style={{ color: "#cbd5e1", fontSize: "12px" }}>— এখনো কোনো সেট নেই —</span>
                                      )}
                                    </td>
                                    <td style={{ textAlign: "right" }}>
                                      <div style={{ display: "inline-flex", gap: "6px", alignItems: "center" }}>
                                        <button
                                          type="button"
                                          className={`btn small ${ch.isDone ? "outline" : "primary"}`}
                                          onClick={() => jumpToCreateForChapter(sub.subject, ch.name)}
                                        >
                                          {ch.isDone ? "＋ আরও সেট" : "＋ প্রশ্ন তৈরি করুন"}
                                        </button>
                                        {sub.inSyllabus && !ch.isExtra && (
                                          <button
                                            type="button"
                                            className="btn ghost small"
                                            title="অধ্যায়টি তালিকা থেকে সরান"
                                            onClick={() => removeSyllabusChapter(sub.id, ch.name)}
                                          >
                                            ✕
                                          </button>
                                        )}
                                      </div>
                                    </td>
                                  </tr>
                                ))}
                              </tbody>
                            </table>
                          </div>
                        )}
                      </section>
                    );
                  })}

                  {filteredSubjects.length === 0 && (
                    <div className="card empty-state">
                      কোনো বিষয় বা অধ্যায় পাওয়া যায়নি। ফিল্টার পরিবর্তন করে দেখুন অথবা নতুন Subject / Chapter যোগ করুন।
                    </div>
                  )}
                </div>

                {/* Add Subject / Chapter Modal */}
                {showSyllabusModal && (
                  <div className="modal-overlay">
                    <div className="modal-card">
                      <div className="section-head">
                        <div>
                          <h2>সিলেবাসে Subject / Chapter যোগ করুন</h2>
                          <p>নতুন বিষয় তৈরি করুন অথবা বিদ্যমান বিষয়ে একাধিক অধ্যায় যোগ করুন।</p>
                        </div>
                        <button className="text-btn" onClick={() => setShowSyllabusModal(false)}>✕</button>
                      </div>
                      <form className="form-stack" onSubmit={handleSaveSyllabusEntry}>
                        <label>বিষয়ের নাম (Subject Name) *</label>
                        <input
                          required
                          list="tracker-existing-subjects"
                          value={syllabusFormSubject}
                          onChange={e => setSyllabusFormSubject(e.target.value)}
                          placeholder="যেমন: জীববিজ্ঞান ১ম পত্র বা Physics 1st Paper"
                        />
                        <datalist id="tracker-existing-subjects">
                          {syllabus.map(s => (
                            <option key={s.id} value={s.subject} />
                          ))}
                        </datalist>

                        <label style={{ marginTop: "8px" }}>
                          অধ্যায়ের তালিকা (প্রতি লাইনে বা কমা দিয়ে আলাদা করে লিখুন) *
                        </label>
                        <textarea
                          required
                          rows="5"
                          value={syllabusFormChapters}
                          onChange={e => setSyllabusFormChapters(e.target.value)}
                          placeholder={"যেমন:\nকোষ ও এর গঠন\nকোষ বিভাজন\nঅণুজীব"}
                        />
                        <small style={{ color: "#64748b", fontSize: "11px" }}>
                          টিপস: প্রশ্ন ব্যাংকের সেটে যে Subject ও Chapter নাম ব্যবহার করেন, এখানেও একই নাম দিলে স্বয়ংক্রিয়ভাবে ম্যাচ হয়ে যাবে।
                        </small>
                        <div style={{ display: "flex", gap: "10px", marginTop: "14px" }}>
                          <button className="btn primary full">সংরক্ষণ করুন</button>
                          <button type="button" className="btn ghost" onClick={() => setShowSyllabusModal(false)}>
                            বাতিল
                          </button>
                        </div>
                      </form>
                    </div>
                  </div>
                )}
              </>
            );
          })()}

          {/* ── PRACTICE MCQ ACCESS CONTROL PAGE ── */}
          {page === "practice-access" && (() => {
            const activeSets = templates.filter(t => !t.is_archived);
            const subjects = [...new Set(activeSets.map(t => t.subject).filter(Boolean))].sort();
            const chapters = [...new Set(
              activeSets
                .filter(t => !practiceSubjectFilter || t.subject === practiceSubjectFilter)
                .map(t => t.chapter_name || "অন্যান্য")
            )].sort();

            const filteredSets = activeSets.filter(t =>
              (!practiceSubjectFilter || t.subject === practiceSubjectFilter) &&
              (!practiceChapterFilter || (t.chapter_name || "অন্যান্য") === practiceChapterFilter)
            );

            // Group filtered sets by Subject -> Chapter
            const groupedByChapter = new Map();
            filteredSets.forEach(t => {
              const key = `${t.subject || "সাধারণ"}|||${t.chapter_name || "অন্যান্য"}`;
              if (!groupedByChapter.has(key)) groupedByChapter.set(key, []);
              groupedByChapter.get(key).push(t);
            });

            const selectedStudent = students.find(s => s.id === practiceStudentId);

            return (
              <>
                <div className="page-heading">
                  <div>
                    <h1>Practice MCQ Control (প্র্যাকটিস কন্ট্রোল)</h1>
                    <p>কোন শিক্ষার্থী কোন বিষয় ও অধ্যায়ের MCQ নিজে নিজে প্র্যাকটিস করতে পারবে তা এখান থেকে নিয়ন্ত্রণ করুন।</p>
                  </div>
                  <div className="stat-counter-badge">
                    মোট অনুমোদিত সেট: <b>{practiceAccessList.length} টি</b>
                  </div>
                </div>

                <div className="dashboard-columns">
                  {/* Left: Student Selector */}
                  <section className="card">
                    <div className="section-head">
                      <div>
                        <h2>১. শিক্ষার্থী নির্বাচন করুন</h2>
                        <p>যার প্র্যাকটিস অনুমতি পরিবর্তন করতে চান তাকে সিলেক্ট করুন</p>
                      </div>
                      <span className="count-pill">{students.length} জন</span>
                    </div>

                    <div className="student-scroll-list" style={{ maxHeight: "520px" }}>
                      {students.map(s => {
                        const allowedCount = practiceAccessList.filter(x => x.student_id === s.id).length;
                        const isSelected = practiceStudentId === s.id;
                        return (
                          <div
                            key={s.id}
                            className={`student-item-card practice-student-row ${isSelected ? "selected" : ""}`}
                            onClick={() => selectPracticeStudent(s.id)}
                          >
                            <div className="avatar">{(s.name || "S")[0]}</div>
                            <div className="student-card-details">
                              <b>{s.name}</b>
                              <small>
                                {s.class_name || "সাধারণ"} · Roll: {s.roll_no || "—"}
                              </small>
                            </div>
                            <span className={`count-pill ${allowedCount > 0 ? "active-pill" : ""}`}>
                              {allowedCount} টি সেট
                            </span>
                          </div>
                        );
                      })}
                      {students.length === 0 && (
                        <div className="empty-state">কোনো শিক্ষার্থী পাওয়া যায়নি।</div>
                      )}
                    </div>
                  </section>

                  {/* Right: Chapter & Set Permissions */}
                  <section className="card">
                    <div className="section-head">
                      <div>
                        <h2>
                          ২. অধ্যায় ও সেট অনুমতি {selectedStudent ? `— ${selectedStudent.name}` : ""}
                        </h2>
                        <p>
                          {selectedStudent
                            ? "নিচ থেকে অধ্যায় বা সেটগুলোতে টিক দিয়ে সংরক্ষণ করুন"
                            : "বাম পাশ থেকে প্রথমে একজন শিক্ষার্থী নির্বাচন করুন"}
                        </p>
                      </div>
                      {selectedStudent && (
                        <button
                          type="button"
                          className="btn primary small"
                          disabled={practiceSaving}
                          onClick={saveStudentPracticeAccess}
                        >
                          {practiceSaving ? "সংরক্ষণ হচ্ছে..." : "💾 সংরক্ষণ করুন"}
                        </button>
                      )}
                    </div>

                    {/* Subject & Chapter Filters */}
                    <div className="admin-filter-bar" style={{ marginBottom: "14px" }}>
                      <select
                        value={practiceSubjectFilter}
                        onChange={e => {
                          setPracticeSubjectFilter(e.target.value);
                          setPracticeChapterFilter("");
                        }}
                      >
                        <option value="">সকল Subject</option>
                        {subjects.map(sub => (
                          <option key={sub} value={sub}>{sub}</option>
                        ))}
                      </select>
                      <select
                        value={practiceChapterFilter}
                        onChange={e => setPracticeChapterFilter(e.target.value)}
                      >
                        <option value="">সকল Chapter</option>
                        {chapters.map(ch => (
                          <option key={ch} value={ch}>{ch}</option>
                        ))}
                      </select>
                    </div>

                    {selectedStudent && filteredSets.length > 0 && (
                      <div className="practice-bulk-bar">
                        <div style={{ display: "flex", gap: "8px", flexWrap: "wrap" }}>
                          <button
                            type="button"
                            className="btn outline small"
                            onClick={() =>
                              setPracticeSelectedTemplateIds(prev => [
                                ...new Set([...prev, ...filteredSets.map(t => t.id)])
                              ])
                            }
                          >
                            ☑ ফিল্টারকৃত সব সিলেক্ট
                          </button>
                          <button
                            type="button"
                            className="btn ghost small"
                            onClick={() => {
                              const ids = new Set(filteredSets.map(t => t.id));
                              setPracticeSelectedTemplateIds(prev => prev.filter(id => !ids.has(id)));
                            }}
                          >
                            ☐ ফিল্টারকৃত সব বাতিল
                          </button>
                        </div>
                        <button
                          type="button"
                          className="btn outline small"
                          disabled={practiceSaving}
                          onClick={() => bulkGrantPracticeToAll(filteredSets.map(t => t.id))}
                          title="ফিল্টারকৃত সেটগুলো সকল শিক্ষার্থীকে অনুমোদন দিন"
                        >
                          👥 সকল শিক্ষার্থীকে দিন
                        </button>
                      </div>
                    )}

                    <div className="practice-chapter-list">
                      {[...groupedByChapter.entries()].map(([key, sets]) => {
                        const [subName, chName] = key.split("|||");
                        const allChecked = sets.every(st => practiceSelectedTemplateIds.includes(st.id));
                        return (
                          <div className="practice-chapter-box" key={key}>
                            <div className="practice-chapter-head">
                              <div>
                                <span className="subject-tag">{subName}</span>
                                <b style={{ marginLeft: "8px", fontSize: "13px", color: "#1e293b" }}>{chName}</b>
                              </div>
                              {selectedStudent && (
                                <button
                                  type="button"
                                  className="text-btn"
                                  style={{ padding: "2px 6px", fontSize: "11px" }}
                                  onClick={() => {
                                    const ids = sets.map(st => st.id);
                                    if (allChecked) {
                                      setPracticeSelectedTemplateIds(prev => prev.filter(id => !ids.includes(id)));
                                    } else {
                                      setPracticeSelectedTemplateIds(prev => [...new Set([...prev, ...ids])]);
                                    }
                                  }}
                                >
                                  {allChecked ? "অধ্যায় বাতিল" : "পুরো অধ্যায় দিন"}
                                </button>
                              )}
                            </div>

                            <div className="practice-set-checks">
                              {sets.map(st => {
                                const checked = practiceSelectedTemplateIds.includes(st.id);
                                return (
                                  <label
                                    key={st.id}
                                    className={`practice-set-check ${checked ? "checked" : ""}`}
                                  >
                                    <input
                                      type="checkbox"
                                      disabled={!selectedStudent}
                                      checked={checked}
                                      onChange={() => togglePracticeTemplate(st.id)}
                                    />
                                    <div style={{ flex: 1, minWidth: 0 }}>
                                      <b>{st.title}</b>
                                      <small>{st.question_count || 0}টি প্রশ্ন</small>
                                    </div>
                                  </label>
                                );
                              })}
                            </div>
                          </div>
                        );
                      })}
                      {filteredSets.length === 0 && (
                        <div className="empty-state">এই ফিল্টারে কোনো প্রশ্ন সেট পাওয়া যায়নি।</div>
                      )}
                    </div>
                  </section>
                </div>
              </>
            );
          })()}

          {/* ── QUESTION BANK PAGE ── */}
          {page === "question-bank" && (
            <>
              <div className="page-heading">
                <div>
                  <h1>Chapter-wise Question Bank (প্রশ্ন ব্যাংক)</h1>
                  <p>বিষয় ও অধ্যায় অনুযায়ী প্রশ্নের সেট তৈরি, এডিট ও ভবিষ্যতে বারবার শিডিউলের সুবিধা।</p>
                </div>
                <button
                  type="button"
                  className="btn outline small"
                  disabled={busy || templates.length === 0}
                  onClick={downloadQuestionBankBackup}
                >
                  {busy ? "ডাউনলোড হচ্ছে..." : "📥 ব্যাকআপ ডাউনলোড (JSON)"}
                </button>
              </div>

              <div className="question-bank-layout">
                {/* Create Question Set Card */}
                <section className="card create-set-card">
                  <div className="card-title-row">
                    <div className="section-icon">＋</div>
                    <div>
                      <h2>Create Question Set (নতুন সেট)</h2>
                      <p>একটি সেট একটি নির্দিষ্ট Chapter ও পরীক্ষার জন্য রাখুন।</p>
                    </div>
                  </div>
                  <form className="form-stack" onSubmit={createTemplate}>
                    <label>সেটের নাম (Exam Title) *</label>
                    <input 
                      required 
                      value={template.title} 
                      onChange={e => setTemplate({ ...template, title: e.target.value })} 
                      placeholder="যেমন: Higher Math 1st Paper - Vector CQ & MCQ" 
                    />
                    
                    <div className="two-cols">
                      <div>
                        <label>বিষয় (Subject) *</label>
                        <input 
                          required 
                          value={template.subject} 
                          onChange={e => setTemplate({ ...template, subject: e.target.value })} 
                          placeholder="Physics / Mathematics" 
                        />
                      </div>
                      <div>
                        <label>অধ্যায় (Chapter) *</label>
                        <input 
                          required 
                          value={template.chapter_name} 
                          onChange={e => setTemplate({ ...template, chapter_name: e.target.value })} 
                          placeholder="যেমন: Vector" 
                        />
                      </div>
                    </div>

                    <label>মোট পূর্ণমান (Total Marks) *</label>
                    <input 
                      type="number" 
                      min="1" 
                      value={template.total_marks} 
                      onChange={e => setTemplate({ ...template, total_marks: e.target.value })} 
                    />

                    <label>বিবরণ / নির্দেশনা (ঐচ্ছিক)</label>
                    <textarea 
                      rows="2" 
                      value={template.description} 
                      onChange={e => setTemplate({ ...template, description: e.target.value })} 
                      placeholder="পরীক্ষার নিয়মাবলী বা বিষয়বস্তু..." 
                    />

                    <div style={{ marginTop: "10px" }}>
                      <button className="btn primary full">
                        ＋ Question Bank-এ সেট সংরক্ষণ করুন
                      </button>
                    </div>
                  </form>
                </section>

                {/* Saved Sets List */}
                <section className="card saved-sets-card">
                  <div className="section-head">
                    <div>
                      <h2>Saved Question Sets (সংরক্ষিত সেট)</h2>
                      <p>{templates.filter(t => !t.is_archived).length}টি সক্রিয় সেট প্রস্তুত রয়েছে</p>
                    </div>
                    <button className="btn ghost small" onClick={loadAdmin}>↻ Refresh</button>
                  </div>

                  <input 
                    className="template-search" 
                    value={templateSearch} 
                    onChange={e => setTemplateSearch(e.target.value)} 
                    placeholder="🔍 সেট, বিষয় বা অধ্যায় দিয়ে খুঁজুন..." 
                  />
                  
                  <div className="template-filters">
                    <select value={templateSubjectFilter} onChange={e => setTemplateSubjectFilter(e.target.value)}>
                      <option value="">সকল Subject</option>
                      {[...new Set(templates.map(t => t.subject).filter(Boolean))].sort().map(v => <option key={v}>{v}</option>)}
                    </select>
                    <select value={templateChapterFilter} onChange={e => setTemplateChapterFilter(e.target.value)}>
                      <option value="">সকল Chapter</option>
                      {[...new Set(templates.map(t => t.chapter_name || "অন্যান্য").filter(Boolean))].sort().map(v => <option key={v}>{v}</option>)}
                    </select>
                  </div>

                  <label className="archived-toggle">
                    <input type="checkbox" checked={showArchivedTemplates} onChange={e => setShowArchivedTemplates(e.target.checked)} /> 
                    Archived সেটসমূহও দেখান
                  </label>

                  <div className="saved-set-list">
                    {templates
                      .filter(t => (showArchivedTemplates || !t.is_archived) && 
                                   (!templateSubjectFilter || t.subject === templateSubjectFilter) && 
                                   (!templateChapterFilter || (t.chapter_name || "অন্যান্য") === templateChapterFilter) && 
                                   (`${t.title} ${t.subject} ${t.chapter_name || ""}`.toLowerCase().includes(templateSearch.toLowerCase())))
                      .map(t => (
                        <article className={activeTemplate === t.id ? "saved-set selected" : "saved-set"} key={t.id}>
                          <div className="set-main">
                            <div className="set-badges">
                              <span className="subject-tag">{t.subject}</span>
                              <span className="chapter-tag">{t.chapter_name || "অন্যান্য"}</span>
                              {t.is_archived && <span className="archived-tag">Archived</span>}
                            </div>
                            <b>{t.title}</b>
                            <small>
                              {t.question_count || 0}টি প্রশ্ন · যোগফল {t.question_marks || 0} নম্বর · পূর্ণমান {t.total_marks}
                            </small>
                          </div>
                          <div className="set-actions">
                            <button className="btn outline small" onClick={() => openTemplate(t.id)}>
                              ✏️ প্রশ্ন যোগ/এডিট
                            </button>
                            <button 
                              className="btn outline small" 
                              title="Generate A4 PDF"
                              onClick={() => {
                                setPaperSubject(t.subject || "");
                                setPaperChapter(t.chapter_name || "");
                                loadPaperTemplate(t.id);
                                setPage("paper-pdf");
                              }}
                            >
                              🖨️ PDF
                            </button>
                            <button 
                              className="btn primary small" 
                              disabled={t.is_archived} 
                              onClick={() => { setSchedule({ ...schedule, template_id: t.id }); setPage("schedule"); }}
                            >
                              🗓️ Schedule
                            </button>
                            <button 
                              className="btn ghost small" 
                              title="Delete Question Set" 
                              onClick={() => deleteTemplate(t)}
                            >
                              🗑️
                            </button>
                          </div>
                        </article>
                      ))}
                    {templates.length === 0 && <div className="empty-state">কোনো Question Set তৈরি করা হয়নি।</div>}
                  </div>
                </section>
              </div>

              {/* Active Question Set Management (Questions & Form) */}
              {activeTemplate && editingTemplate && (
                <section className="card question-manager" style={{ marginTop: "25px" }}>
                  <div className="section-head">
                    <div>
                      <span className="exam-tag assigned">Active Question Editor</span>
                      <h2 style={{ marginTop: "6px" }}>{editingTemplate.title} — প্রশ্ন ও বিবরণ ম্যানেজমেন্ট</h2>
                      <p>নিচ থেকে প্রশ্ন এডিট করুন, নতুন প্রশ্ন যোগ করুন এবং মোট নম্বর মেলান।</p>
                    </div>
                    <button className="btn ghost small" onClick={() => { setActiveTemplate(null); setEditingTemplate(null); setTemplateQuestions([]); setEditingQuestion(null); }}>
                      ✕ বন্ধ করুন (Close Editor)
                    </button>
                  </div>

                  {/* Marks Consistency Indicator */}
                  <div className="marks-status-indicator">
                    <span>
                      🎯 সেটের মোট পূর্ণমান: <b>{targetTotalMarks}</b>
                    </span>
                    <span>
                      📝 যুক্ত করা প্রশ্নের মোট নম্বর: <b>{activeTemplateQuestionMarks}</b>
                    </span>
                    {activeTemplateQuestionMarks === targetTotalMarks ? (
                      <span className="badge-pill-success">✓ নম্বর পূর্ণাঙ্গভাবে মিলেছে</span>
                    ) : (
                      <span className="badge-pill-warning">
                        ⚠️ পার্থক্য: {Math.abs(targetTotalMarks - activeTemplateQuestionMarks)} নম্বর বাকি
                      </span>
                    )}
                  </div>

                  {/* Template Meta Edit Grid */}
                  <form className="template-edit-grid" onSubmit={updateTemplate} style={{ marginTop: "14px" }}>
                    <div>
                      <label>সেটের নাম</label>
                      <input required value={editingTemplate.title} onChange={e => setEditingTemplate({ ...editingTemplate, title: e.target.value })} />
                    </div>
                    <div>
                      <label>Subject</label>
                      <input required value={editingTemplate.subject} onChange={e => setEditingTemplate({ ...editingTemplate, subject: e.target.value })} />
                    </div>
                    <div>
                      <label>Chapter</label>
                      <input required value={editingTemplate.chapter_name} onChange={e => setEditingTemplate({ ...editingTemplate, chapter_name: e.target.value })} />
                    </div>
                    <div>
                      <label>পূর্ণমান (Total Marks)</label>
                      <input type="number" min="1" value={editingTemplate.total_marks} onChange={e => setEditingTemplate({ ...editingTemplate, total_marks: e.target.value })} />
                    </div>
                    <div className="span-all">
                      <label>বিবরণ</label>
                      <textarea rows="2" value={editingTemplate.description} onChange={e => setEditingTemplate({ ...editingTemplate, description: e.target.value })} />
                    </div>
                    <div className="template-edit-actions span-all">
                      <button className="btn primary">তথ্য আপডেট করুন (Update Set Info)</button>
                      <button 
                        type="button" 
                        className="btn ghost" 
                        onClick={() => setTemplateArchived({ id: editingTemplate.id, is_archived: templates.find(t => t.id === editingTemplate.id)?.is_archived || false })}
                      >
                        {templates.find(t => t.id === editingTemplate.id)?.is_archived ? "Unarchive Set" : "Archive Set"}
                      </button>
                    </div>
                  </form>

                  {/* Questions List */}
                  <div className="question-manager-heading">
                    <div>
                      <h3>এই সেটের প্রশ্নসমূহ ({templateQuestions.length}টি প্রশ্ন)</h3>
                      <small>শিক্ষার্থী পরীক্ষায় এই প্রশ্নগুলো ঠিক এই ক্রমেই পাবে।</small>
                    </div>
                  </div>

                  <div className="saved-question-list">
                    {templateQuestions.map((q, i) => (
                      <article className="saved-question" key={q.id}>
                        <div className="question-number">{i + 1}</div>
                        <div className="question-detail">
                          <div className="question-meta">
                            <span>{q.question_type === "mcq" ? "MCQ প্রশ্ন" : "লিখিত / CQ প্রশ্ন"}</span>
                            <span>{q.marks} নম্বর</span>
                          </div>
                          <MathText text={q.question_text} />
                          {q.question_type === "mcq" && (q.options || []).length > 0 && (
                            <div className="question-options-preview">
                              {q.options.map((o, j) => (
                                <div key={j}>
                                  <b>{String.fromCharCode(65 + j)}.</b> <MathText text={o} />
                                </div>
                              ))}
                            </div>
                          )}
                          {q.correct_answer && (
                            <div className="correct-answer-preview">
                              ✓ সঠিক উত্তর: <MathText text={q.correct_answer} />
                            </div>
                          )}
                          {q.explanation && (
                            <div className="correct-answer-preview" style={{ color: "#b7791f", marginTop: "4px" }}>
                              💡 ব্যাখ্যা: <MathText text={q.explanation} />
                            </div>
                          )}
                          {(q.files || []).map(f => (
                            <p className="template-file-link" key={f.id}>
                              📎 <a href={templateFileUrls[f.id] || "#"} target="_blank" rel="noreferrer">{f.file_name} ↗</a>
                            </p>
                          ))}
                        </div>
                        <div className="question-actions">
                          <button className="btn outline small" onClick={() => beginEditQuestion(q)}>
                            ✏️ Edit
                          </button>
                          <button className="btn danger-outline small" onClick={() => deleteTemplateQuestion(q)}>
                            🗑️ Delete
                          </button>
                        </div>
                      </article>
                    ))}
                    {templateQuestions.length === 0 && (
                      <div className="empty-state">এই সেটে এখনো কোনো প্রশ্ন যোগ করা হয়নি। নিচে থেকে প্রশ্ন যোগ করুন।</div>
                    )}
                  </div>

                  {/* Add / Edit Question Form */}
                  <div className="question-form-panel">
                    <div className="section-head">
                      <div>
                        <h3>{editingQuestion ? "প্রশ্ন এডিট করুন (Edit Question)" : "নতুন প্রশ্ন যোগ করুন (Add Question)"}</h3>
                        <p>গণিত বা সমীকরণের জন্য $formula$ অথবা $$formula$$ ব্যবহার করুন।</p>
                      </div>
                      {editingQuestion && (
                        <button className="text-btn" onClick={() => { setEditingQuestion(null); setQuestion({ text: "", type: "mcq", marks: 1, options: ["", "", "", ""], correct: "", file: null }); }}>
                          ✕ এডিট বাতিল
                        </button>
                      )}
                    </div>

                    {/* Quick Formula Helper Buttons */}
                    <div className="formula-chips">
                      <span style={{ fontSize: "11px", color: "#697b95", fontWeight: 600 }}>গণিত প্রতীক:</span>
                      {[
                        { label: "ভগ্নাংশ \\frac{a}{b}", text: "\\frac{a}{b}" },
                        { label: "বর্গমূল \\sqrt{x}", text: "\\sqrt{x}" },
                        { label: "পাওয়ার x^2", text: "x^{2}" },
                        { label: "কোণ \\theta", text: "\\theta" },
                        { label: "পাই \\pi", text: "\\pi" },
                        { label: "প্লাস-মাইনাস \\pm", text: "\\pm" }
                      ].map(item => (
                        <button 
                          key={item.label} 
                          type="button" 
                          className="formula-chip" 
                          onClick={() => setQuestion({ ...question, text: `${question.text} $${item.text}$` })}
                        >
                          {item.label}
                        </button>
                      ))}
                    </div>

                    <form className="form-stack" onSubmit={saveTemplateQuestion} style={{ marginTop: "12px" }}>
                      <label>প্রশ্নের বিবরণ (Question Text) *</label>
                      <textarea 
                        rows="4" 
                        required 
                        value={question.text} 
                        onChange={e => setQuestion({ ...question, text: e.target.value })} 
                        placeholder="প্রশ্নের বর্ণনা লিখুন... সমীকরণের জন্য $x^2 + y^2 = r^2$ ব্যবহার করুন।" 
                      />

                      <div className="two-cols">
                        <div>
                          <label>প্রশ্নের ধরন (Question Type) *</label>
                          <select value={question.type} onChange={e => setQuestion({ ...question, type: e.target.value, correct: "" })}>
                            <option value="mcq">MCQ (বহুনির্বাচনী)</option>
                            <option value="written">Written / CQ (সৃজনশীল / লিখিত)</option>
                          </select>
                        </div>
                        <div>
                          <label>নম্বর (Marks) *</label>
                          <input 
                            type="number" 
                            min="0.5" 
                            step="0.5" 
                            value={question.marks} 
                            onChange={e => setQuestion({ ...question, marks: e.target.value })} 
                          />
                        </div>
                      </div>

                      {question.type === "mcq" && (
                        <>
                          <div className="options-builder">
                            {question.options.map((o, i) => (
                              <div key={i}>
                                <label>Option {String.fromCharCode(65 + i)}</label>
                                <input 
                                  value={o} 
                                  onChange={e => setQuestion({ ...question, options: question.options.map((v, j) => i === j ? e.target.value : v) })} 
                                  placeholder={`অপশন ${String.fromCharCode(65 + i)}`}
                                />
                              </div>
                            ))}
                          </div>
                          
                          <label>সঠিক উত্তর কোনটি? (Correct Option) *</label>
                          <select value={question.correct} onChange={e => setQuestion({ ...question, correct: e.target.value })}>
                            <option value="">সঠিক উত্তর নির্বাচন করুন</option>
                            {question.options.filter(Boolean).map(o => <option key={o} value={o}>{o}</option>)}
                          </select>
                        </>
                      )}

                      <label>প্রশ্নের ব্যাখ্যা / Explanation (ঐচ্ছিক)</label>
                      <textarea 
                        rows="3" 
                        value={question.explanation || ""} 
                        onChange={e => setQuestion({ ...question, explanation: e.target.value })} 
                        placeholder="পরীক্ষা শেষে শিক্ষার্থী উত্তরমালার সাথে এই ব্যাখ্যা দেখতে পাবে... যেমন: F = ma সূত্রানুসারে ত্বরণ দ্বিগুণ হবে..." 
                      />

                      <label>প্রশ্নের ছবি বা PDF সংযুক্ত করুন (ঐচ্ছিক)</label>
                      <input type="file" accept={ACCEPT} onChange={e => setQuestion({ ...question, file: e.target.files?.[0] || null })} />

                      <div style={{ marginTop: "10px" }}>
                        <button className="btn primary">
                          {editingQuestion ? "💾 পরিবর্তন সংরক্ষণ করুন (Save Edit)" : "＋ প্রশ্ন সেটে যোগ করুন (Add Question)"}
                        </button>
                      </div>
                    </form>
                  </div>
                </section>
              )}
            </>
          )}

          {/* ── QUESTION PAPER PDF GENERATOR PAGE ── */}
          {page === "paper-pdf" && (() => {
            const toBn = n => String(n).replace(/\d/g, d => "০১২৩৪৫৬৭৮৯"[d]);
            const optBn = ["ক", "খ", "গ", "ঘ"];
            const activeTemplates = templates.filter(t => !t.is_archived);
            const paperSubjects = [...new Set(activeTemplates.map(t => t.subject).filter(Boolean))];
            const paperChapters = [...new Set(
              activeTemplates
                .filter(t => !paperSubject || t.subject === paperSubject)
                .map(t => t.chapter_name)
                .filter(Boolean)
            )];
            const paperSets = activeTemplates.filter(
              t => (!paperSubject || t.subject === paperSubject) && (!paperChapter || t.chapter_name === paperChapter)
            );
            const selectedPaperTpl = activeTemplates.find(t => t.id === paperTemplateId);

            return (
              <>
                <div className="page-heading no-print">
                  <div>
                    <h1>Question Paper PDF (অফলাইন প্রশ্নপত্র)</h1>
                    <p>হেডিং লিখে বিষয়, অধ্যায় ও সেট সিলেক্ট করলেই A4 সাইজে ২ কলামের প্রিন্ট-রেডি PDF তৈরি হবে।</p>
                  </div>
                  <button
                    type="button"
                    className="btn primary"
                    disabled={!selectedPaperTpl || paperQuestions.length === 0 || paperLoading}
                    onClick={() => window.print()}
                  >
                    🖨️ Print / Save as PDF (A4)
                  </button>
                </div>

                {/* Controls Card */}
                <section className="card no-print" style={{ marginBottom: "20px" }}>
                  <div className="two-cols">
                    <div>
                      <label>প্রতিষ্ঠানের নাম / প্রধান হেডিং *</label>
                      <input
                        value={paperHeading}
                        onChange={e => setPaperHeading(e.target.value)}
                        placeholder="যেমন: MR. SIMPLE ACADEMY"
                      />
                    </div>
                    <div>
                      <label>পরীক্ষার উপ-শিরোনাম (Sub-heading)</label>
                      <input
                        value={paperSubHeading}
                        onChange={e => setPaperSubHeading(e.target.value)}
                        placeholder="যেমন: সাপ্তাহিক মডেল টেস্ট / অফলাইন পরীক্ষা"
                      />
                    </div>
                  </div>

                  <div className="two-cols" style={{ marginTop: "12px" }}>
                    <div>
                      <label>সময়</label>
                      <input
                        value={paperDuration}
                        onChange={e => setPaperDuration(e.target.value)}
                        placeholder="যেমন: ৫০ মিনিট"
                      />
                    </div>
                    <div>
                      <label>তারিখ</label>
                      <input
                        value={paperDate}
                        onChange={e => setPaperDate(e.target.value)}
                        placeholder="যেমন: ০৬/১২/২০২৬"
                      />
                    </div>
                  </div>

                  <div className="paper-select-grid" style={{ marginTop: "14px" }}>
                    <div>
                      <label>১. বিষয় (Subject)</label>
                      <select
                        value={paperSubject}
                        onChange={e => {
                          setPaperSubject(e.target.value);
                          setPaperChapter("");
                          loadPaperTemplate("");
                        }}
                      >
                        <option value="">সকল বিষয়...</option>
                        {paperSubjects.map(sub => (
                          <option key={sub} value={sub}>{sub}</option>
                        ))}
                      </select>
                    </div>

                    <div>
                      <label>২. অধ্যায় (Chapter)</label>
                      <select
                        value={paperChapter}
                        onChange={e => {
                          setPaperChapter(e.target.value);
                          loadPaperTemplate("");
                        }}
                      >
                        <option value="">সকল অধ্যায়...</option>
                        {paperChapters.map(ch => (
                          <option key={ch} value={ch}>{ch}</option>
                        ))}
                      </select>
                    </div>

                    <div>
                      <label>৩. প্রশ্ন সেট (Set) *</label>
                      <select
                        value={paperTemplateId}
                        onChange={e => loadPaperTemplate(e.target.value)}
                      >
                        <option value="">সেট নির্বাচন করুন...</option>
                        {paperSets.map(t => (
                          <option key={t.id} value={t.id}>
                            {t.title} ({t.question_count ?? 0}টি প্রশ্ন)
                          </option>
                        ))}
                      </select>
                    </div>
                  </div>

                  <div className="paper-toggles-row">
                    <label className="paper-toggle-check">
                      <input
                        type="checkbox"
                        checked={paperColumns === 2}
                        onChange={e => setPaperColumns(e.target.checked ? 2 : 1)}
                      />
                      <span>২ কলাম লেআউট (A4 Board Standard)</span>
                    </label>
                    <label className="paper-toggle-check">
                      <input
                        type="checkbox"
                        checked={paperShowAnswers}
                        onChange={e => setPaperShowAnswers(e.target.checked)}
                      />
                      <span>সঠিক উত্তর ও ব্যাখ্যা দেখান (Teacher Answer Key)</span>
                    </label>
                  </div>
                </section>

                {/* Live A4 Printable Paper */}
                {paperLoading ? (
                  <div className="card empty-state">প্রশ্নপত্র লোড হচ্ছে...</div>
                ) : !selectedPaperTpl ? (
                  <div className="card empty-state no-print">
                    উপরে থেকে <b>বিষয়</b>, <b>অধ্যায়</b> ও <b>প্রশ্ন সেট</b> সিলেক্ট করলে এখানে A4 ২-কলাম প্রশ্নপত্র তৈরি হয়ে যাবে।
                  </div>
                ) : (
                  <div className="paper-preview-scroll">
                    <article className="paper-a4-sheet">
                      <header className="paper-header">
                        <h1>{paperHeading || "MR. SIMPLE ACADEMY"}</h1>
                        {paperSubHeading && <p className="paper-sub">{paperSubHeading}</p>}
                        <p className="paper-topic-line">
                          বিষয়: <b>{selectedPaperTpl.subject}</b> &nbsp;|&nbsp; অধ্যায়: <b>{selectedPaperTpl.chapter_name}</b> &nbsp;|&nbsp; সেট: <b>{selectedPaperTpl.title}</b>
                        </p>
                        <div className="paper-meta-bar">
                          <span>সময়: {paperDuration}</span>
                          <span>পূর্ণমান: {toBn(selectedPaperTpl.total_marks || paperQuestions.length)}</span>
                          <span>তারিখ: {paperDate}</span>
                        </div>
                        <p className="paper-instruction">
                          [দ্রষ্টব্য: প্রতিটি প্রশ্নের মান সমান। সঠিক উত্তরটি বেছে নিয়ে উত্তরপত্রে চিহ্নিত করো।]
                        </p>
                      </header>

                      <div className={`paper-questions-body ${paperColumns === 2 ? "two-col" : "one-col"}`}>
                        {paperQuestions.map((q, idx) => (
                          <div className="paper-q-item" key={q.id || idx}>
                            <div className="paper-q-title">
                              <span className="paper-q-num">{toBn(idx + 1)}.</span>
                              <div className="paper-q-text">
                                <MathText text={q.question_text} />
                              </div>
                            </div>

                            {q.question_type === "mcq" && Array.isArray(q.options) && (
                              <div className="paper-options-grid">
                                {q.options.map((opt, oIdx) => {
                                  const isCorrect = paperShowAnswers && q.correct_answer === opt;
                                  return (
                                    <div
                                      key={oIdx}
                                      className={`paper-opt ${isCorrect ? "correct-ans" : ""}`}
                                    >
                                      <span className="paper-opt-label">({optBn[oIdx] || oIdx + 1})</span>
                                      <MathText text={opt} />
                                    </div>
                                  );
                                })}
                              </div>
                            )}

                            {paperShowAnswers && q.explanation && (
                              <div className="paper-explanation">
                                <b>ব্যাখ্যা:</b> <MathText text={q.explanation} />
                              </div>
                            )}
                          </div>
                        ))}
                      </div>
                    </article>
                  </div>
                )}
              </>
            );
          })()}

          {/* ── SCHEDULE EXAM WIZARD PAGE ── */}
          {page === "schedule" && (
            <>
              <div className="page-heading">
                <div>
                  <h1>Schedule an Exam (পরীক্ষা নির্ধারণ)</h1>
                  <p>প্রশ্নব্যাংক থেকে সেট বেছে সময় ও শিক্ষার্থী নির্বাচন করে পরীক্ষা এসাইন করুন।</p>
                </div>
              </div>

              <section className="card schedule-card">
                <form className="form-stack" onSubmit={scheduleTemplate}>
                  
                  {/* Step 1: Select Question Set */}
                  <div className="step-title">
                    <span>01</span>
                    <div>
                      <b>Select Question Set (প্রশ্ন সেট নির্বাচন)</b>
                      <small>বিষয় ও অধ্যায় ফিল্টার করে সহজেই আপনার সেট বেছে নিন</small>
                    </div>
                  </div>

                  <div className="two-cols" style={{ marginBottom: "8px" }}>
                    <select
                      value={scheduleSubjectFilter}
                      onChange={e => {
                        setScheduleSubjectFilter(e.target.value);
                        setScheduleChapterFilter("");
                      }}
                    >
                      <option value="">সকল বিষয় (All Subjects)</option>
                      {[...new Set(templates.filter(t => !t.is_archived).map(t => t.subject).filter(Boolean))].sort().map(s => (
                        <option key={s} value={s}>{s}</option>
                      ))}
                    </select>
                    <select
                      value={scheduleChapterFilter}
                      onChange={e => setScheduleChapterFilter(e.target.value)}
                    >
                      <option value="">সকল অধ্যায় (All Chapters)</option>
                      {[...new Set(
                        templates
                          .filter(t => !t.is_archived && (!scheduleSubjectFilter || t.subject === scheduleSubjectFilter))
                          .map(t => t.chapter_name)
                          .filter(Boolean)
                      )].sort().map(c => (
                        <option key={c} value={c}>{c}</option>
                      ))}
                    </select>
                  </div>

                  <select required value={schedule.template_id} onChange={e => setSchedule({ ...schedule, template_id: e.target.value })}>
                    <option value="">পরীক্ষা নির্বাচন করুন...</option>
                    {templates
                      .filter(t => !t.is_archived)
                      .filter(t => !scheduleSubjectFilter || t.subject === scheduleSubjectFilter)
                      .filter(t => !scheduleChapterFilter || t.chapter_name === scheduleChapterFilter)
                      .map(t => (
                        <option value={t.id} key={t.id}>
                          {t.subject} · {t.chapter_name || "অন্যান্য"} · {t.title} ({t.question_count || 0}টি প্রশ্ন, {t.total_marks} নম্বর)
                        </option>
                      ))}
                  </select>

                  {schedule.template_id && templates.find(t => t.id === schedule.template_id) && (
                    <div className="selected-template-summary">
                      <b>{templates.find(t => t.id === schedule.template_id).title}</b>
                      <span>
                        বিষয়: {templates.find(t => t.id === schedule.template_id).subject} · অধ্যায়: {templates.find(t => t.id === schedule.template_id).chapter_name || "অন্যান্য"} · {templates.find(t => t.id === schedule.template_id).question_count || 0}টি প্রশ্ন · পূর্ণমান {templates.find(t => t.id === schedule.template_id).total_marks}
                      </span>
                    </div>
                  )}

                  {/* Step 2: Date & Duration */}
                  <div className="step-title">
                    <span>02</span>
                    <div>
                      <b>Date, Time & Duration (সময় ও স্থায়িত্ব)</b>
                      <small>পরীক্ষা শুরুর সময় এবং কত মিনিট সময় পাবে তা ঠিক করুন</small>
                    </div>
                  </div>

                  <div className="two-cols">
                    <div>
                      <label>পরীক্ষা শুরু ও সক্রিয় হওয়ার সময় *</label>
                      <input 
                        type="datetime-local" 
                        required 
                        value={schedule.starts_at} 
                        onChange={e => setSchedule({ ...schedule, starts_at: e.target.value })} 
                      />
                      <div className="quick-duration-chips">
                        <button
                          type="button"
                          className="chip-btn"
                          onClick={() => {
                            const d = new Date();
                            d.setMinutes(d.getMinutes() - d.getTimezoneOffset());
                            setSchedule({ ...schedule, starts_at: d.toISOString().slice(0, 16) });
                          }}
                        >
                          ⚡ এখনই
                        </button>
                        <button
                          type="button"
                          className="chip-btn"
                          onClick={() => {
                            const d = new Date();
                            d.setHours(19, 0, 0, 0);
                            d.setMinutes(d.getMinutes() - d.getTimezoneOffset());
                            setSchedule({ ...schedule, starts_at: d.toISOString().slice(0, 16) });
                          }}
                        >
                          🌆 আজ সন্ধ্যা ৭টা
                        </button>
                        <button
                          type="button"
                          className="chip-btn"
                          onClick={() => {
                            const d = new Date();
                            d.setDate(d.getDate() + 1);
                            d.setHours(11, 0, 0, 0);
                            d.setMinutes(d.getMinutes() - d.getTimezoneOffset());
                            setSchedule({ ...schedule, starts_at: d.toISOString().slice(0, 16) });
                          }}
                        >
                          🌅 কাল সকাল ১১টা
                        </button>
                      </div>
                    </div>
                    <div>
                      <label>পরীক্ষার সময়সীমা (মিনিট) *</label>
                      <input 
                        type="number" 
                        min="1" 
                        required 
                        value={schedule.duration} 
                        onChange={e => setSchedule({ ...schedule, duration: e.target.value })} 
                      />
                    </div>
                  </div>

                  {/* Duration Quick Helpers */}
                  <div className="quick-duration-chips">
                    {[15, 20, 30, 45, 60, 90, 120].map(mins => (
                      <button 
                        key={mins} 
                        type="button" 
                        className={`chip-btn ${Number(schedule.duration) === mins ? "active" : ""}`}
                        onClick={() => setSchedule({ ...schedule, duration: mins })}
                      >
                        {mins} মিনিট
                      </button>
                    ))}
                  </div>

                  {/* Custom Availability Window (Hours) */}
                  <div style={{ marginTop: "14px" }}>
                    <label>পরীক্ষায় বসার মেয়াদ / উইন্ডো (ঘণ্টা) *</label>
                    <div style={{ display: "flex", gap: "10px", alignItems: "center", flexWrap: "wrap" }}>
                      <input
                        type="number"
                        min="1"
                        max="720"
                        required
                        style={{ width: "130px" }}
                        value={schedule.window_hours}
                        onChange={e => setSchedule({ ...schedule, window_hours: e.target.value })}
                      />
                      <div className="quick-duration-chips" style={{ margin: 0 }}>
                        {[6, 12, 24, 48, 72].map(hrs => (
                          <button
                            key={hrs}
                            type="button"
                            className={`chip-btn ${Number(schedule.window_hours) === hrs ? "active" : ""}`}
                            onClick={() => setSchedule({ ...schedule, window_hours: hrs })}
                          >
                            {hrs} ঘণ্টা
                          </button>
                        ))}
                      </div>
                    </div>
                    <small className="muted" style={{ display: "block", marginTop: "4px" }}>
                      শিক্ষার্থীরা পরীক্ষা শুরুর সময় থেকে কত ঘণ্টা পর্যন্ত পরীক্ষায় অংশ নিতে পারবে।
                    </small>
                  </div>

                  {/* Step 3: Assign Students */}
                  <div className="step-title">
                    <span>03</span>
                    <div>
                      <b>Assign Students (শিক্ষার্থী নির্বাচন)</b>
                      <small>যারা এই পরীক্ষায় অংশ নেবে তাদের নির্বাচন করুন</small>
                    </div>
                  </div>

                  {/* Student Search & Quick Select in Schedule Wizard */}
                  <div className="admin-filter-bar" style={{ margin: "10px 0" }}>
                    <input 
                      type="text" 
                      placeholder="🔍 শিক্ষার্থী খুঁজুন..." 
                      value={scheduleStudentSearch} 
                      onChange={e => setScheduleStudentSearch(e.target.value)} 
                    />
                    <select value={scheduleClassFilter} onChange={e => setScheduleClassFilter(e.target.value)}>
                      <option value="">সকল শ্রেণি (All Classes)</option>
                      {uniqueClasses.map(c => <option key={c} value={c}>{c}</option>)}
                    </select>
                  </div>

                  <div className="student-select-head">
                    <b>শিক্ষার্থী তালিকা ({students.length} জনের মধ্যে {schedule.student_ids.length} জন নির্বাচিত)</b>
                    <div style={{ display: "flex", gap: "6px" }}>
                      <button 
                        type="button" 
                        className="btn outline small" 
                        onClick={() => setSchedule({ ...schedule, student_ids: students.map(s => s.id) })}
                      >
                        সবাইকে সিলেক্ট করুন (Select All)
                      </button>
                      <button 
                        type="button" 
                        className="btn ghost small" 
                        onClick={() => setSchedule({ ...schedule, student_ids: [] })}
                      >
                        মুছে দিন (Clear)
                      </button>
                    </div>
                  </div>

                  <div className="student-check-grid">
                    {students
                      .filter(s => {
                        const matchesSearch = `${s.name} ${s.class_name || ""} ${s.roll_no || ""}`.toLowerCase().includes(scheduleStudentSearch.toLowerCase());
                        const matchesClass = !scheduleClassFilter || s.class_name === scheduleClassFilter;
                        return matchesSearch && matchesClass;
                      })
                      .map(s => (
                        <label key={s.id} className="student-check">
                          <input 
                            type="checkbox" 
                            checked={schedule.student_ids.includes(s.id)} 
                            onChange={e => setSchedule({
                              ...schedule,
                              student_ids: e.target.checked 
                                ? [...schedule.student_ids, s.id] 
                                : schedule.student_ids.filter(id => id !== s.id)
                            })} 
                          />
                          <span className="avatar small-avatar">{(s.name || "S")[0]}</span>
                          <span>
                            <b>{s.name}</b>
                            <small>{s.class_name || "Student"} · Roll {s.roll_no || "—"}</small>
                          </span>
                        </label>
                      ))}
                  </div>

                  <div className="schedule-summary">
                    <div>
                      <b style={{ fontSize: "14px", color: "#19375f" }}>
                        মোট {schedule.student_ids.length} জন শিক্ষার্থী নির্বাচন করা হয়েছে
                      </b>
                      <p style={{ margin: "2px 0 0", fontSize: "12px", color: "#7a8a9e" }}>
                        Publish করলে শিক্ষার্থীদের ড্যাশবোর্ডে {Number(schedule.window_hours || 12)} ঘণ্টার কাউন্টডাউনসহ পরীক্ষা দৃশ্যমান হবে।
                      </p>
                    </div>
                    <button className="btn primary" style={{ padding: "12px 24px" }}>
                      🚀 Publish Exam Schedule
                    </button>
                  </div>
                </form>
              </section>
            </>
          )}

          {/* ── SCHEDULED EXAMS PAGE ── */}
          {page === "scheduled" && (
            <>
              <div className="page-heading">
                <div>
                  <h1>Scheduled Exams (নির্ধারিত পরীক্ষাসমূহ)</h1>
                  <p>পূর্বে ও বর্তমানে শিডিউল করা সকল পরীক্ষার তালিকা এবং ফলাফল মনিটরিং।</p>
                </div>
                <button className="btn primary" onClick={() => setPage("schedule")}>
                  ＋ নতুন পরীক্ষা শিডিউল করুন
                </button>
              </div>

              <section className="card">
                {/* Filter Toolbar */}
                <div className="admin-filter-bar" style={{ marginBottom: "16px" }}>
                  <input 
                    type="text" 
                    placeholder="🔍 পরীক্ষার নাম বা বিষয় দিয়ে খুঁজুন..." 
                    value={scheduledSearch} 
                    onChange={e => setScheduledSearch(e.target.value)} 
                  />
                  <select value={scheduledStatusFilter} onChange={e => setScheduledStatusFilter(e.target.value)}>
                    <option value="all">সকল পরীক্ষা (All Exams)</option>
                    <option value="upcoming">চলমান ও আসন্ন (Upcoming)</option>
                    <option value="past">পূর্বের পরীক্ষা (Past Exams)</option>
                  </select>
                </div>

                <div className="table-scroll">
                  <table className="admin-table">
                    <thead>
                      <tr>
                        <th>EXAM TITLE</th>
                        <th>SUBJECT</th>
                        <th>SCHEDULED TIME</th>
                        <th>DURATION</th>
                        <th>TOTAL MARKS</th>
                        <th>ACTIONS</th>
                      </tr>
                    </thead>
                    <tbody>
                      {filteredScheduled.map(e => (
                        <tr key={e.id}>
                          <td>
                            <b>{e.title}</b>
                            <small>{e.description || "কোনো বিবরণ নেই"}</small>
                          </td>
                          <td>
                            <span className="subject-tag">{e.subject}</span>
                          </td>
                          <td>{new Date(e.starts_at).toLocaleString("bn-BD")}</td>
                          <td>
                            {e.duration_minutes} মিনিট
                            <small style={{ display: "block", color: "#718096" }}>⏳ {e.window_hours || 12}h উইন্ডো</small>
                          </td>
                          <td><b>{e.total_marks}</b> নম্বর</td>
                          <td>
                            <div style={{ display: "flex", gap: "6px" }}>
                              <button 
                                className="btn outline small"
                                onClick={() => { setSubmissionExamFilter(e.id); setPage("submissions"); }}
                              >
                                খাতা দেখুন ↗
                              </button>
                              <button 
                                className="btn danger-outline small"
                                title="Delete Exam"
                                onClick={() => deleteScheduledExam(e)}
                              >
                                🗑️
                              </button>
                            </div>
                          </td>
                        </tr>
                      ))}
                    </tbody>
                  </table>
                </div>
                {filteredScheduled.length === 0 && <div className="empty-state">কোনো পরীক্ষা শিডিউল করা নেই।</div>}
              </section>
            </>
          )}

          {/* ── SUBMISSIONS & GRADING PAGE ── */}
          {page === "submissions" && (
            <>
              <div className="page-heading">
                <div>
                  <h1>Submissions & Grading (খাতা মূল্যায়ন ও ফলাফল)</h1>
                  <p>শিক্ষার্থীদের জমা দেওয়া লিখিত ও বহুনির্বাচনী খাতা যাচাই, মার্কস প্রদান ও ফিডব্যাক।</p>
                </div>
              </div>

              {/* Submissions Filter Tabs */}
              <div className="student-tabs" style={{ marginTop: 0 }}>
                <button 
                  className={`tab-btn ${submissionTab === "pending" ? "active" : ""}`}
                  onClick={() => setSubmissionTab("pending")}
                >
                  ⏳ মূল্যায়ন বাকি (Pending) <span className="tab-badge">{pendingAttempts.length}</span>
                </button>
                <button 
                  className={`tab-btn ${submissionTab === "graded" ? "active" : ""}`}
                  onClick={() => setSubmissionTab("graded")}
                >
                  ✅ মূল্যায়িত (Graded) <span className="tab-badge">{gradedAttempts.length}</span>
                </button>
                <button 
                  className={`tab-btn ${submissionTab === "all" ? "active" : ""}`}
                  onClick={() => setSubmissionTab("all")}
                >
                  সব খাতা (All) <span className="tab-badge">{attempts.length}</span>
                </button>
              </div>

              {/* Filter Toolbar */}
              <div className="admin-filter-bar" style={{ marginBottom: "16px" }}>
                <input 
                  type="text" 
                  placeholder="🔍 শিক্ষার্থীর নাম বা পরীক্ষার নাম..." 
                  value={submissionSearch} 
                  onChange={e => setSubmissionSearch(e.target.value)} 
                />
                <select value={submissionExamFilter} onChange={e => setSubmissionExamFilter(e.target.value)}>
                  <option value="">সকল পরীক্ষা (All Exams)</option>
                  {scheduled.map(e => <option key={e.id} value={e.id}>{e.title}</option>)}
                </select>
              </div>

              {/* Submissions Table */}
              <section className="card">
                <div className="table-scroll">
                  <table className="admin-table">
                    <thead>
                      <tr>
                        <th>STUDENT</th>
                        <th>EXAM</th>
                        <th>MCQ SCORE</th>
                        <th>WRITTEN SCORE</th>
                        <th>SUBMITTED TIME</th>
                        <th>STATUS</th>
                        <th>ACTION</th>
                      </tr>
                    </thead>
                    <tbody>
                      {filteredAttempts.map(a => {
                        const isGraded = a.graded_at != null;
                        return (
                          <tr key={a.id}>
                            <td>
                              <b>{a.student_name || "Student"}</b>
                            </td>
                            <td>{a.exam_title}</td>
                            <td>
                              <span className="meta-pill">{a.mcq_score}/{a.mcq_total}</span>
                            </td>
                            <td>
                              {isGraded ? <b>{a.written_score} নম্বর</b> : <span className="muted">—</span>}
                            </td>
                            <td>{a.submitted_at ? new Date(a.submitted_at).toLocaleString("bn-BD") : "In progress"}</td>
                            <td>
                              {isGraded ? (
                                <span className="status-chip" style={{ background: "#eaf7ee", color: "#18734c" }}>✓ মূল্যায়িত</span>
                              ) : (
                                <span className="pending-chip">⏳ মূল্যায়নের অপেক্ষায়</span>
                              )}
                            </td>
                            <td>
                              <button 
                                className={`btn small ${isGraded ? "outline" : "primary"}`} 
                                disabled={a.status !== "submitted"} 
                                onClick={() => openGrade(a)}
                              >
                                {isGraded ? "খাতা দেখুন / পুনঃনিরীক্ষা" : "✍️ খাতা মূল্যায়ন করুন"}
                              </button>
                            </td>
                          </tr>
                        );
                      })}
                    </tbody>
                  </table>
                </div>
                {filteredAttempts.length === 0 && (
                  <div className="empty-state">এই ক্যাটাগরিতে কোনো খাতা পাওয়া যায়নি।</div>
                )}
              </section>

              {/* Dedicated Grading Modal / Drawer */}
              {grading && (
                <div className="modal-overlay">
                  <div className="grading-modal-card">
                    <div className="section-head">
                      <div>
                        <span className="exam-tag assigned">খাতা মূল্যায়ন ইন্টারফেস</span>
                        <h2 style={{ marginTop: "6px" }}>{grading.student_name} — {grading.exam_title}</h2>
                        <p>MCQ অটোমেটিক স্কোরের সাথে লিখিত উত্তরের নম্বর যুক্ত করে ফলাফল প্রকাশ করুন।</p>
                      </div>
                      <button className="text-btn" onClick={() => setGrading(null)}>✕ বন্ধ করুন</button>
                    </div>

                    <div className="grading-layout">
                      {/* Left: Questions & Student Answers */}
                      <div className="grading-questions-pane">
                        <div className="score-summary-card">
                          <div>
                            <small>MCQ স্কোর</small>
                            <h3>{grading.mcq_score} / {grading.mcq_total}</h3>
                          </div>
                          <div>
                            <small>লিখিত নম্বর (মোট)</small>
                            <h3>
                              {Object.values(gradingMarks).reduce((a, b) => a + Number(b || 0), 0)} নম্বর
                            </h3>
                          </div>
                          <div>
                            <small>সর্বমোট অর্জিত স্কোর</small>
                            <h3 style={{ color: "#18734c" }}>
                              {grading.mcq_score + Object.values(gradingMarks).reduce((a, b) => a + Number(b || 0), 0)}
                            </h3>
                          </div>
                        </div>

                        {/* Written Questions Answers */}
                        {(grading.written_questions || []).map((q, i) => (
                          <div className="grading-question-item" key={q.id}>
                            <div className="question-head">
                              <b>প্রশ্ন {i + 1} (পূর্ণমান: {q.marks} নম্বর)</b>
                            </div>
                            <div className="question-body">
                              <MathText text={q.question_text} />
                            </div>

                            <div className="student-written-answer-box">
                              <small style={{ color: "#78879e", fontWeight: 700 }}>শিক্ষার্থীর টাইপ করা উত্তর:</small>
                              <p style={{ margin: "6px 0 0", whiteSpace: "pre-wrap" }}>
                                {grading.answers?.[q.id] || "শিক্ষার্থী টাইপ করে কোনো উত্তর লেখেনি।"}
                              </p>
                            </div>

                            <div style={{ marginTop: "10px", display: "flex", alignItems: "center", gap: "10px" }}>
                              <label style={{ margin: 0, fontWeight: 700 }}>এই প্রশ্নে প্রাপ্ত নম্বর (Max {q.marks}):</label>
                              <input 
                                type="number" 
                                min="0" 
                                max={q.marks} 
                                step="0.5" 
                                value={gradingMarks[q.id] ?? ""} 
                                onChange={e => setGradingMarks({ ...gradingMarks, [q.id]: e.target.value })} 
                                style={{ width: "90px", fontWeight: 700 }}
                              />
                            </div>
                          </div>
                        ))}

                        {/* Uploaded Answer Files */}
                        <div style={{ marginTop: "20px" }}>
                          <h3>সংযুক্ত উত্তরের ছবি / PDF</h3>
                          {(grading.answer_files || []).length === 0 ? (
                            <p className="muted">কোনো ছবি বা PDF ফাইল সংযুক্ত করা হয়নি।</p>
                          ) : (
                            <div className="answer-files-grid">
                              {(grading.answer_files || []).map(f => (
                                <div className="answer-file-card" key={f.id}>
                                  <div style={{ display: "flex", alignItems: "center", gap: "8px" }}>
                                    <span>📎</span>
                                    <b>{f.file_name}</b>
                                  </div>
                                  <a 
                                    className="btn outline small" 
                                    href={answerUrls[f.id]} 
                                    target="_blank" 
                                    rel="noreferrer"
                                  >
                                    বড় করে দেখুন ↗
                                  </a>
                                </div>
                              ))}
                            </div>
                          )}
                        </div>
                      </div>

                      {/* Right: Feedback & Publish Action */}
                      <div className="grading-feedback-pane">
                        <h3>শিক্ষকের মূল্যায়ন ও মন্তব্য</h3>
                        <p style={{ fontSize: "12px", color: "#78879e" }}>
                          এই মন্তব্যটি শিক্ষার্থী তার রেজাল্ট শিটে দেখতে পাবে।
                        </p>

                        <div className="quick-feedback-tags">
                          {[
                            "অনেক সুন্দর ও নিখুঁত হয়েছে! 👍",
                            "হিসাবে সামান্য ভুল ছিল, তবে পদ্ধতি সঠিক।",
                            "পরের বার আরও মনোযোগ দিয়ে সময় ম্যানেজ করবে।",
                            "দারুণ প্রস্তুতি! চালিয়ে যাও।"
                          ].map(text => (
                            <button 
                              key={text} 
                              type="button" 
                              className="quick-feedback-tag" 
                              onClick={() => setFeedback(prev => prev ? `${prev} ${text}` : text)}
                            >
                              ＋ {text}
                            </button>
                          ))}
                        </div>

                        <textarea 
                          rows="6" 
                          value={feedback} 
                          onChange={e => setFeedback(e.target.value)} 
                          placeholder="শিক্ষার্থীর জন্য উৎসাহমূলক পরামর্শ বা ভুলত্রুটি তুলে ধরুন..." 
                          style={{ marginTop: "12px" }}
                        />

                        <div style={{ marginTop: "20px" }}>
                          <button className="btn primary full" style={{ padding: "14px", fontSize: "15px" }} onClick={saveGrade}>
                            🚀 ফলাফল প্রকাশ করুন (Publish Result)
                          </button>
                          <button type="button" className="btn ghost full" style={{ marginTop: "8px" }} onClick={() => setGrading(null)}>
                            বাতিল
                          </button>
                        </div>
                      </div>
                    </div>
                  </div>
                </div>
              )}
            </>
          )}

          {error && <div className="toast error-toast">{error} <button onClick={() => setError("")}>✕</button></div>}
          {notice && <div className="toast success-toast">{notice}</div>}
        </main>
      </section>
    </div>
  );
}

export default App;
