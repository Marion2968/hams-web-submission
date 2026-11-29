import { useState } from 'react'
import './App.css'

const CURRICULUM_BY_LEVEL = {
  Primary: {
    'P.1': ['Literacy', 'Mathematics', 'English', 'Religious Education', 'Creative Arts & PE'],
    'P.2': ['Literacy', 'Mathematics', 'English', 'Religious Education', 'Creative Arts & PE'],
    'P.3': ['Literacy', 'Mathematics', 'English', 'Religious Education', 'Creative Arts & PE'],
    'P.4': ['Mathematics', 'English Language', 'Integrated Science', 'Social Studies', 'Religious Education', 'Local Language'],
    'P.5': ['Mathematics', 'English Language', 'Integrated Science', 'Social Studies', 'Religious Education', 'Kiswahili'],
    'P.6': ['Mathematics', 'English Language', 'Integrated Science', 'Social Studies', 'Religious Education', 'Kiswahili'],
    'P.7': ['Mathematics', 'English Language', 'Integrated Science', 'Social Studies', 'Religious Education', 'Kiswahili'],
  },
  Secondary: {
    'S.1': ['Mathematics', 'English Language', 'Physics', 'Chemistry', 'Biology', 'History & Political Education', 'Geography', 'ICT', 'Entrepreneurship'],
    'S.2': ['Mathematics', 'English Language', 'Physics', 'Chemistry', 'Biology', 'History & Political Education', 'Geography', 'ICT', 'Entrepreneurship'],
    'S.3': ['Mathematics', 'English Language', 'Physics', 'Chemistry', 'Biology', 'History & Political Education', 'Geography', 'ICT', 'Entrepreneurship', 'Literature in English'],
    'S.4': ['Mathematics', 'English Language', 'Physics', 'Chemistry', 'Biology', 'History & Political Education', 'Geography', 'ICT', 'Entrepreneurship', 'Agriculture'],
    'S.5': ['General Paper', 'Subsidiary ICT', 'Mathematics', 'Physics', 'Chemistry', 'Biology', 'Economics', 'History', 'Geography', 'Entrepreneurship'],
    'S.6': ['General Paper', 'Subsidiary ICT', 'Mathematics', 'Physics', 'Chemistry', 'Biology', 'Economics', 'History', 'Geography', 'Entrepreneurship'],
  },
}

const CLASSES_BY_LEVEL = {
  Primary: ['All Classes', ...Object.keys(CURRICULUM_BY_LEVEL.Primary)],
  Secondary: ['All Classes', ...Object.keys(CURRICULUM_BY_LEVEL.Secondary)],
}

const INITIAL_ASSIGNMENTS = [
  {
    id: 1,
    title: 'Fractions & Word Problems',
    course: 'Mathematics',
    schoolLevel: 'Primary',
    className: 'P.5',
    dueDate: '2026-12-05',
    instructions: 'Solve all 10 fraction word problems showing working steps.',
    status: 'Pending',
    submissionNote: '',
    submittedAt: null,
    score: null,
    feedback: '',
  },
  {
    id: 2,
    title: 'Database Schema & SQL Queries',
    course: 'ICT',
    schoolLevel: 'Secondary',
    className: 'S.4',
    dueDate: '2026-12-08',
    instructions: 'Design normalized tables and write SELECT/JOIN queries.',
    status: 'Submitted',
    submissionNote: 'Submitted ER diagram and SQL script notes.',
    submittedAt: '2026-11-27',
    score: null,
    feedback: '',
  },
  {
    id: 3,
    title: 'Comprehension & Grammar Exercise',
    course: 'English Language',
    schoolLevel: 'Primary',
    className: 'P.6',
    dueDate: '2026-11-22',
    instructions: 'Answer passage questions in complete sentences.',
    status: 'Graded',
    submissionNote: 'Completed passage and tense worksheet.',
    submittedAt: '2026-11-20',
    score: '18 / 20',
    feedback: 'Clear answers and neat sentence structure.',
  },
  {
    id: 4,
    title: 'Kinematics & Motion Graphs',
    course: 'Physics',
    schoolLevel: 'Secondary',
    className: 'S.3',
    dueDate: '2026-11-24',
    instructions: 'Plot velocity-time graphs and calculate acceleration.',
    status: 'Graded',
    submissionNote: 'Uploaded motion graph calculations.',
    submittedAt: '2026-11-21',
    score: '17 / 20',
    feedback: 'Good graph labeling; check units on question 4.',
  },
]

const INITIAL_ANNOUNCEMENTS = [
  {
    id: 1,
    title: 'Primary Termly Reading & Numeracy Check',
    course: 'Academic Office',
    schoolLevel: 'Primary',
    className: 'P.5',
    date: '2026-11-28',
    body: 'P.5 pupils should complete pending Mathematics and English exercises before Friday.',
  },
  {
    id: 2,
    title: 'Secondary Lab & Practical Submission Notice',
    course: 'Academic Office',
    schoolLevel: 'Secondary',
    className: 'S.4',
    date: '2026-11-26',
    body: 'S.4 students must upload practical notes and review teacher feedback in the Grades tab.',
  },
]

function getSubjectsFor(level, className) {
  const levelMap = CURRICULUM_BY_LEVEL[level] || CURRICULUM_BY_LEVEL.Primary
  const firstClass = Object.keys(levelMap)[0]
  return levelMap[className] || levelMap[firstClass]
}

function App() {
  const [screen, setScreen] = useState('login')
  const [role, setRole] = useState('Student')
  const [schoolLevel, setSchoolLevel] = useState('Primary')
  const [selectedClass, setSelectedClass] = useState('All Classes')
  const [activeTab, setActiveTab] = useState('Assignments')

  const [email, setEmail] = useState('')
  const [password, setPassword] = useState('')
  const [resetEmail, setResetEmail] = useState('')
  const [resetStatus, setResetStatus] = useState('')
  const [error, setError] = useState('')

  const [assignments, setAssignments] = useState(INITIAL_ASSIGNMENTS)
  const [statusFilter, setStatusFilter] = useState('All')

  // Teacher new assignment state
  const [title, setTitle] = useState('')
  const [formLevel, setFormLevel] = useState('Primary')
  const [formClass, setFormClass] = useState('P.5')
  const [course, setCourse] = useState('Mathematics')
  const [dueDate, setDueDate] = useState('2026-12-14')
  const [instructions, setInstructions] = useState('')

  // Submission & grading drafts
  const [submissionDrafts, setSubmissionDrafts] = useState({})
  const [scoreDrafts, setScoreDrafts] = useState({})
  const [feedbackDrafts, setFeedbackDrafts] = useState({})

  // Announcements state
  const [announcements, setAnnouncements] = useState(INITIAL_ANNOUNCEMENTS)
  const [annTitle, setAnnTitle] = useState('')
  const [annCourse, setAnnCourse] = useState('Academic Office')
  const [annLevel, setAnnLevel] = useState('Primary')
  const [annClass, setAnnClass] = useState('P.5')
  const [annBody, setAnnBody] = useState('')

  function handleLevelChange(nextLevel) {
    const defaultClass = nextLevel === 'Primary' ? 'P.5' : 'S.3'
    setSchoolLevel(nextLevel)
    setSelectedClass('All Classes')
    setFormLevel(nextLevel)
    setFormClass(defaultClass)
    setCourse(getSubjectsFor(nextLevel, defaultClass)[0])
    setAnnLevel(nextLevel)
    setAnnClass(defaultClass)
  }

  function handleFormLevelChange(nextLevel) {
    const defaultClass = nextLevel === 'Primary' ? 'P.5' : 'S.3'
    setFormLevel(nextLevel)
    setFormClass(defaultClass)
    setCourse(getSubjectsFor(nextLevel, defaultClass)[0])
  }

  function handleFormClassChange(nextClass) {
    setFormClass(nextClass)
    setCourse(getSubjectsFor(formLevel, nextClass)[0])
  }

  function handleAnnLevelChange(nextLevel) {
    setAnnLevel(nextLevel)
    setAnnClass(nextLevel === 'Primary' ? 'P.5' : 'S.3')
  }

  function handleLogin(e) {
    e.preventDefault()
    if (!email.trim() || !password.trim()) {
      setError('Enter both email and password.')
      return
    }
    setError('')
    setScreen('dashboard')
  }

  function handleReset(e) {
    e.preventDefault()
    if (!resetEmail.trim()) {
      setResetStatus('Enter your account email first.')
      return
    }
    setResetStatus(`Reset link sent to ${resetEmail}.`)
  }

  function handleCreateAssignment(e) {
    e.preventDefault()
    if (!title.trim()) return

    const created = {
      id: Date.now(),
      title: title.trim(),
      course: course || 'General Subject',
      schoolLevel: formLevel,
      className: formClass,
      dueDate,
      instructions: instructions.trim() || 'Complete the assigned classwork.',
      status: 'Pending',
      submissionNote: '',
      submittedAt: null,
      score: null,
      feedback: '',
    }
    setAssignments([created, ...assignments])
    setTitle('')
    setInstructions('')
  }

  function handleSubmitWork(id) {
    const note = (submissionDrafts[id] || '').trim() || 'Submitted via HAMS Web'
    const today = new Date().toISOString().slice(0, 10)
    setAssignments(
      assignments.map((item) =>
        item.id === id
          ? { ...item, status: 'Submitted', submissionNote: note, submittedAt: today }
          : item
      )
    )
  }

  function handleSaveGrade(id) {
    const rawScore = (scoreDrafts[id] || '18').trim()
    const formattedScore = rawScore.includes('/') ? rawScore : `${rawScore} / 20`
    const note = (feedbackDrafts[id] || '').trim() || 'Reviewed by teacher.'

    setAssignments(
      assignments.map((item) =>
        item.id === id
          ? { ...item, status: 'Graded', score: formattedScore, feedback: note }
          : item
      )
    )
  }

  function handlePostAnnouncement(e) {
    e.preventDefault()
    if (!annTitle.trim() || !annBody.trim()) return

    const item = {
      id: Date.now(),
      title: annTitle.trim(),
      course: annCourse.trim() || 'Academic Office',
      schoolLevel: annLevel,
      className: annClass,
      date: new Date().toISOString().slice(0, 10),
      body: annBody.trim(),
    }
    setAnnouncements([item, ...announcements])
    setAnnTitle('')
    setAnnBody('')
  }

  const levelAndClassAssignments = assignments.filter((item) => {
    const matchesLevel = item.schoolLevel === schoolLevel
    const matchesClass = selectedClass === 'All Classes' || item.className === selectedClass
    return matchesLevel && matchesClass
  })

  const visibleAssignments =
    statusFilter === 'All'
      ? levelAndClassAssignments
      : levelAndClassAssignments.filter((item) => item.status === statusFilter)

  const visibleAnnouncements = announcements.filter((notice) => {
    const matchesLevel = notice.schoolLevel === schoolLevel
    const matchesClass = selectedClass === 'All Classes' || notice.className === selectedClass
    return matchesLevel && matchesClass
  })

  if (screen === 'forgot') {
    return (
      <div className="hams-auth-wrap">
        <div className="hams-card">
          <h1 className="hams-brand">HAMS Password Recovery</h1>
          <p className="hams-subtitle">Enter your email to receive reset instructions.</p>
          <form className="hams-form" onSubmit={handleReset}>
            <input
              className="hams-input"
              type="email"
              placeholder="Email address"
              value={resetEmail}
              onChange={(e) => setResetEmail(e.target.value)}
            />
            <button className="hams-primary-btn" type="submit">
              Send Reset Link
            </button>
          </form>
          {resetStatus && <p className="hams-subtitle" style={{ marginTop: 12 }}>{resetStatus}</p>}
          <button className="hams-link-btn" type="button" onClick={() => setScreen('login')}>
            Back to Sign In
          </button>
        </div>
      </div>
    )
  }

  if (screen === 'dashboard') {
    const classOptions = CLASSES_BY_LEVEL[schoolLevel]
    const availableSubjects = getSubjectsFor(formLevel, formClass)

    return (
      <div className="hams-dash-wrap">
        <header className="hams-topbar">
          <div>
            <h1 style={{ margin: 0, fontSize: '1.35rem' }}>
              HAMS {schoolLevel} — {role} Portal
            </h1>
            <p>
              {email || 'user@hams.edu'} · Level: <strong>{schoolLevel}</strong> · Class:{' '}
              <strong>{selectedClass}</strong>
            </p>
          </div>
          <div className="hams-actions">
            <button
              className="hams-accent-btn"
              type="button"
              onClick={() => handleLevelChange(schoolLevel === 'Primary' ? 'Secondary' : 'Primary')}
            >
              Switch to {schoolLevel === 'Primary' ? 'Secondary' : 'Primary'}
            </button>
            <button
              className="hams-accent-btn"
              type="button"
              onClick={() => setRole(role === 'Student' ? 'Teacher' : 'Student')}
            >
              Switch to {role === 'Student' ? 'Teacher' : 'Student'}
            </button>
            <button
              className="hams-secondary-btn"
              type="button"
              onClick={() => setScreen('login')}
            >
              Sign Out
            </button>
          </div>
        </header>

        <section className="hams-panel" style={{ padding: '12px 16px', marginBottom: 14 }}>
          <div style={{ display: 'flex', flexWrap: 'wrap', alignItems: 'center', justifyContent: 'space-between', gap: 10 }}>
            <div className="hams-filters" style={{ marginBottom: 0 }}>
              {classOptions.map((cls) => (
                <button
                  key={cls}
                  type="button"
                  className={`hams-filter-btn ${selectedClass === cls ? 'active' : ''}`}
                  onClick={() => setSelectedClass(cls)}
                >
                  {cls}
                </button>
              ))}
            </div>
            <span className="hams-meta">
              {schoolLevel} classes ({schoolLevel === 'Primary' ? 'P.1–P.7' : 'S.1–S.6'})
            </span>
          </div>
        </section>

        <nav className="hams-nav-tabs" aria-label="Portal sections">
          {['Assignments', 'Submissions', 'Grades', 'Announcements'].map((tab) => (
            <button
              key={tab}
              type="button"
              className={`hams-tab-btn ${activeTab === tab ? 'active' : ''}`}
              onClick={() => setActiveTab(tab)}
            >
              {tab}
            </button>
          ))}
        </nav>

        {activeTab === 'Assignments' && (
          <>
            {role === 'Teacher' && (
              <section className="hams-panel">
                <h2 style={{ margin: '0 0 12px', fontSize: '1.05rem', color: 'var(--hams-navy)' }}>
                  Teacher Portal — Publish Class Assignment
                </h2>
                <form className="hams-form" onSubmit={handleCreateAssignment}>
                  <div style={{ display: 'grid', gridTemplateColumns: 'repeat(auto-fit, minmax(150px, 1fr))', gap: 10 }}>
                    <select
                      className="hams-select"
                      value={formLevel}
                      onChange={(e) => handleFormLevelChange(e.target.value)}
                    >
                      <option value="Primary">Primary</option>
                      <option value="Secondary">Secondary</option>
                    </select>
                    <select
                      className="hams-select"
                      value={formClass}
                      onChange={(e) => handleFormClassChange(e.target.value)}
                    >
                      {CLASSES_BY_LEVEL[formLevel]
                        .filter((c) => c !== 'All Classes')
                        .map((c) => (
                          <option key={c} value={c}>
                            {c}
                          </option>
                        ))}
                    </select>
                    <select
                      className="hams-select"
                      value={course}
                      onChange={(e) => setCourse(e.target.value)}
                    >
                      {availableSubjects.map((subj) => (
                        <option key={subj} value={subj}>
                          {subj}
                        </option>
                      ))}
                    </select>
                    <input
                      className="hams-input"
                      type="text"
                      placeholder="Assignment title"
                      value={title}
                      onChange={(e) => setTitle(e.target.value)}
                    />
                    <input
                      className="hams-input"
                      type="date"
                      value={dueDate}
                      onChange={(e) => setDueDate(e.target.value)}
                    />
                  </div>
                  <input
                    className="hams-input"
                    type="text"
                    placeholder="Instructions or deliverables"
                    value={instructions}
                    onChange={(e) => setInstructions(e.target.value)}
                  />
                  <button className="hams-primary-btn" type="submit">
                    Publish Assignment
                  </button>
                </form>
              </section>
            )}

            <section className="hams-panel">
              <div className="hams-filters">
                {['All', 'Pending', 'Submitted', 'Graded'].map((statusTab) => (
                  <button
                    key={statusTab}
                    type="button"
                    className={`hams-filter-btn ${statusFilter === statusTab ? 'active' : ''}`}
                    onClick={() => setStatusFilter(statusTab)}
                  >
                    {statusTab}
                  </button>
                ))}
              </div>

              <div className="hams-list">
                {visibleAssignments.length === 0 ? (
                  <p className="hams-meta">
                    No assignments found for {schoolLevel} ({selectedClass}) under {statusFilter}.
                  </p>
                ) : (
                  visibleAssignments.map((item) => (
                    <article key={item.id} className="hams-item">
                      <div className="hams-item-top">
                        <div>
                          <h3>{item.title}</h3>
                          <p className="hams-meta">
                            {item.course} · Due {item.dueDate}
                          </p>
                          <p className="hams-meta" style={{ marginTop: 4 }}>
                            {item.instructions}
                          </p>
                        </div>
                        <div>
                          <span className="hams-level-badge">
                            {item.schoolLevel} · {item.className}
                          </span>
                          <span className="hams-badge">{item.status}</span>
                          {item.score && <strong>{item.score}</strong>}
                        </div>
                      </div>

                      {role === 'Student' && item.status === 'Pending' && (
                        <div className="hams-grade-row">
                          <input
                            className="hams-input"
                            style={{ flex: '1 1 240px' }}
                            type="text"
                            placeholder="Add submission note or link..."
                            value={submissionDrafts[item.id] ?? ''}
                            onChange={(e) =>
                              setSubmissionDrafts({ ...submissionDrafts, [item.id]: e.target.value })
                            }
                          />
                          <button
                            type="button"
                            className="hams-accent-btn"
                            onClick={() => handleSubmitWork(item.id)}
                          >
                            Submit Work
                          </button>
                        </div>
                      )}

                      {item.submissionNote && (
                        <div className="hams-sub-box">
                          <strong>Submission:</strong> {item.submissionNote}
                          {item.submittedAt ? ` (${item.submittedAt})` : ''}
                        </div>
                      )}
                    </article>
                  ))
                )}
              </div>
            </section>
          </>
        )}

        {activeTab === 'Submissions' && (
          <section className="hams-panel">
            <h2 style={{ margin: '0 0 12px', fontSize: '1.05rem', color: 'var(--hams-navy)' }}>
              {role === 'Teacher'
                ? `${schoolLevel} (${selectedClass}) Submissions Queue`
                : `My ${schoolLevel} (${selectedClass}) Submissions`}
            </h2>
            <div className="hams-list">
              {levelAndClassAssignments
                .filter((item) => item.status !== 'Pending')
                .map((item) => (
                  <article key={item.id} className="hams-item">
                    <div className="hams-item-top">
                      <div>
                        <h3>{item.title}</h3>
                        <p className="hams-meta">
                          {item.course} · Submitted {item.submittedAt || 'Recently'}
                        </p>
                      </div>
                      <div>
                        <span className="hams-level-badge">
                          {item.schoolLevel} · {item.className}
                        </span>
                        <span className="hams-badge">{item.status}</span>
                      </div>
                    </div>
                    <div className="hams-sub-box">
                      {item.submissionNote || 'Submitted without extra note.'}
                    </div>
                  </article>
                ))}
            </div>
          </section>
        )}

        {activeTab === 'Grades' && (
          <section className="hams-panel">
            <h2 style={{ margin: '0 0 12px', fontSize: '1.05rem', color: 'var(--hams-navy)' }}>
              {role === 'Teacher'
                ? `${schoolLevel} (${selectedClass}) Gradebook & Feedback`
                : `${schoolLevel} (${selectedClass}) Grades & Feedback`}
            </h2>
            <div className="hams-list">
              {levelAndClassAssignments.map((item) => (
                <article key={item.id} className="hams-item">
                  <div className="hams-item-top">
                    <div>
                      <h3>{item.title}</h3>
                      <p className="hams-meta">{item.course}</p>
                    </div>
                    <div>
                      <span className="hams-level-badge">
                        {item.schoolLevel} · {item.className}
                      </span>
                      <span className="hams-badge">{item.status}</span>
                      <strong>{item.score || 'Not graded yet'}</strong>
                    </div>
                  </div>

                  {item.feedback && (
                    <div className="hams-sub-box">
                      <strong>Feedback:</strong> {item.feedback}
                    </div>
                  )}

                  {role === 'Teacher' && (
                    <div className="hams-grade-row">
                      <input
                        type="text"
                        placeholder="18/20"
                        className="hams-score-input"
                        value={scoreDrafts[item.id] ?? ''}
                        onChange={(e) =>
                          setScoreDrafts({ ...scoreDrafts, [item.id]: e.target.value })
                        }
                      />
                      <input
                        type="text"
                        placeholder="Write feedback note..."
                        className="hams-input"
                        style={{ flex: '1 1 220px' }}
                        value={feedbackDrafts[item.id] ?? ''}
                        onChange={(e) =>
                          setFeedbackDrafts({ ...feedbackDrafts, [item.id]: e.target.value })
                        }
                      />
                      <button
                        type="button"
                        className="hams-primary-btn"
                        onClick={() => handleSaveGrade(item.id)}
                      >
                        Save Grade
                      </button>
                    </div>
                  )}
                </article>
              ))}
            </div>
          </section>
        )}

        {activeTab === 'Announcements' && (
          <section className="hams-panel">
            <h2 style={{ margin: '0 0 12px', fontSize: '1.05rem', color: 'var(--hams-navy)' }}>
              {schoolLevel} ({selectedClass}) Announcements
            </h2>

            {role === 'Teacher' && (
              <form className="hams-form" onSubmit={handlePostAnnouncement} style={{ marginBottom: 18 }}>
                <div style={{ display: 'grid', gridTemplateColumns: 'repeat(auto-fit, minmax(150px, 1fr))', gap: 10 }}>
                  <select
                    className="hams-select"
                    value={annLevel}
                    onChange={(e) => handleAnnLevelChange(e.target.value)}
                  >
                    <option value="Primary">Primary</option>
                    <option value="Secondary">Secondary</option>
                  </select>
                  <select
                    className="hams-select"
                    value={annClass}
                    onChange={(e) => setAnnClass(e.target.value)}
                  >
                    {CLASSES_BY_LEVEL[annLevel]
                      .filter((c) => c !== 'All Classes')
                      .map((c) => (
                        <option key={c} value={c}>
                          {c}
                        </option>
                      ))}
                  </select>
                  <input
                    className="hams-input"
                    type="text"
                    placeholder="Announcement title"
                    value={annTitle}
                    onChange={(e) => setAnnTitle(e.target.value)}
                  />
                  <input
                    className="hams-input"
                    type="text"
                    placeholder="Department or subject"
                    value={annCourse}
                    onChange={(e) => setAnnCourse(e.target.value)}
                  />
                </div>
                <textarea
                  className="hams-textarea"
                  rows={2}
                  placeholder="Write announcement details..."
                  value={annBody}
                  onChange={(e) => setAnnBody(e.target.value)}
                />
                <button className="hams-primary-btn" type="submit">
                  Post Announcement
                </button>
              </form>
            )}

            <div className="hams-list">
              {visibleAnnouncements.length === 0 ? (
                <p className="hams-meta">
                  No announcements for {schoolLevel} ({selectedClass}).
                </p>
              ) : (
                visibleAnnouncements.map((notice) => (
                  <article key={notice.id} className="hams-item">
                    <div className="hams-item-top">
                      <div>
                        <h3>{notice.title}</h3>
                        <p className="hams-meta">
                          {notice.course} · {notice.date}
                        </p>
                      </div>
                      <span className="hams-level-badge">
                        {notice.schoolLevel} · {notice.className}
                      </span>
                    </div>
                    <p style={{ margin: '8px 0 0' }}>{notice.body}</p>
                  </article>
                ))
              )}
            </div>
          </section>
        )}
      </div>
    )
  }

  return (
    <div className="hams-auth-wrap">
      <div className="hams-card">
        <h1 className="hams-brand">HAMS Web</h1>
        <p className="hams-subtitle">Homework and Academic Management System</p>

        <div className="hams-role-row">
          {['Student', 'Teacher'].map((r) => (
            <button
              key={r}
              type="button"
              className={`hams-role-btn ${role === r ? 'active' : ''}`}
              onClick={() => setRole(r)}
            >
              {r}
            </button>
          ))}
        </div>

        <div className="hams-level-row">
          {['Primary', 'Secondary'].map((lvl) => (
            <button
              key={lvl}
              type="button"
              className={`hams-level-btn ${schoolLevel === lvl ? 'active' : ''}`}
              onClick={() => handleLevelChange(lvl)}
            >
              {lvl}
            </button>
          ))}
        </div>

        <form className="hams-form" onSubmit={handleLogin}>
          <input
            className="hams-input"
            type="email"
            placeholder="Email address"
            value={email}
            onChange={(e) => setEmail(e.target.value)}
          />
          <input
            className="hams-input"
            type="password"
            placeholder="Password"
            value={password}
            onChange={(e) => setPassword(e.target.value)}
          />
          <button className="hams-primary-btn" type="submit">
            Continue as {role} ({schoolLevel})
          </button>
        </form>

        {error && <p className="hams-error">{error}</p>}

        <button className="hams-link-btn" type="button" onClick={() => setScreen('forgot')}>
          Forgot password?
        </button>
      </div>
    </div>
  )
}

export default App