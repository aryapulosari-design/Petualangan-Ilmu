import { useEffect, useRef, useState } from 'react'
import { Link, Navigate, useParams, useSearchParams } from 'react-router-dom'
import {
  ArrowLeft,
  ArrowRight,
  BookOpen,
  Check,
  Code2,
  FlaskConical,
  Play,
  Send,
  Square,
  Terminal,
} from 'lucide-react'
import { useLearning } from '../context/LearningContext'
import { Brand, Button, Notice } from '../components/ui/Primitives'
import { findPythonModule, pythonModules } from '../content/pythonSmp'
import { pythonLabPath } from '../lib/catalog'
import SmpSources from '../components/ui/SmpSources'
import './pythonLab.css'

export default function PythonLabPage() {
  const { moduleSlug } = useParams()
  const [search] = useSearchParams()
  const { session, assignments, memberships, submissions, getLesson } = useLearning()
  const drafts = useRef({})
  const selected = moduleSlug
    ? pythonModules.find((entry) => entry.slug === moduleSlug)
    : pythonModules[0]
  if (!selected) return <Navigate to={pythonLabPath} replace />
  const assignment =
    session?.role === 'student'
      ? assignments.find(
          (entry) =>
            entry.id === search.get('tugas') &&
            memberships.includes(entry.class_id) &&
            findPythonModule(getLesson(entry.lesson_id)?.slug) === selected,
        )
      : null
  const submission =
    assignment && submissions.find((entry) => entry.assignment_id === assignment.id)
  const index = pythonModules.indexOf(selected)
  const draftKey = `petualangan-ilmu:python:${selected.slug}:${session?.user_id || session?.role || 'guest'}:${assignment?.id || ''}`
  return (
    <div className="python-lab">
      <a className="skip-link" href="#isi-lab">
        Langsung ke isi
      </a>
      <header className="python-lab-top">
        <Brand />
        <div className="row wrap gap-sm">
          <Link to={session ? `/${session.role}` : '/'} className="python-lab-back">
            <ArrowLeft size={16} /> {session ? 'Ruang belajar' : 'Beranda'}
          </Link>
        </div>
      </header>
      <main id="isi-lab" className="python-lab-main">
        <header className="python-lab-hero">
          <p>
            <Code2 size={17} /> Kelas VII–IX SMP <span aria-hidden="true">/</span> Fase D
          </p>
          <h1>Kelas Pemrograman SMP</h1>
          <p>
            Belajar Python dari program pertama sampai proyek inventaris. Baca contoh, tebak
            hasilnya, lalu coba sendiri.
          </p>
        </header>
        <div className="python-lab-layout">
          <nav className="python-lab-nav" aria-label="Modul Python">
            <h2>
              <BookOpen size={17} /> Modul belajar
            </h2>
            <ol>
              {pythonModules.map((entry, position) => (
                <li key={entry.slug}>
                  <Link
                    to={`${pythonLabPath}/${entry.slug}`}
                    aria-current={selected === entry ? 'page' : undefined}
                  >
                    <span aria-hidden="true">{position + 1}</span>
                    {entry.title}
                  </Link>
                </li>
              ))}
            </ol>
          </nav>
          <LabModule
            key={draftKey}
            module={selected}
            index={index}
            assignment={assignment}
            submission={submission}
            drafts={drafts.current}
            draftKey={draftKey}
          />
        </div>
      </main>
    </div>
  )
}

function LabModule({ module, index, assignment, submission, drafts, draftKey }) {
  const [draft] = useState(() => {
    try {
      return drafts[draftKey] || JSON.parse(window.sessionStorage.getItem(draftKey))
    } catch {
      return drafts[draftKey]
    }
  })
  const [active, setActive] = useState(assignment || draft ? 'challenge' : 'example')
  const [example, setExample] = useState(module.example)
  const [exampleInput, setExampleInput] = useState(module.exampleInput)
  const [code, setCode] = useState(draft?.code ?? module.starter)
  const [input, setInput] = useState(draft?.input ?? module.cases[0].input)
  const [job, setJob] = useState(null)
  const [results, setResults] = useState(null)
  const [status, setStatus] = useState('')
  const jobId = useRef(0)
  const editor = useRef(null)
  const isExample = active === 'example'
  const running = Boolean(job)
  const next = pythonModules[index + 1]

  function run(check = false) {
    const source = isExample ? example : code
    if (!source.trim()) {
      setStatus('Tulis kode Python terlebih dahulu.')
      return
    }
    setResults(null)
    setStatus('Menyiapkan Python…')
    setJob({
      id: ++jobId.current,
      code: source,
      inputs: check ? module.cases.map((entry) => entry.input) : [isExample ? exampleInput : input],
      check,
    })
  }

  function change(field, value) {
    setResults(null)
    setStatus('')
    if (isExample) {
      if (field === 'code') setExample(value)
      else setExampleInput(value)
      return
    }
    drafts[draftKey] = { code, input, [field]: value }
    try {
      window.sessionStorage.setItem(draftKey, JSON.stringify(drafts[draftKey]))
    } catch {
      // Draf dalam memori tetap tersedia selama halaman terbuka.
    }
    if (field === 'code') setCode(value)
    else setInput(value)
  }

  function finish(error, values) {
    setJob(null)
    if (error) {
      setStatus(error)
      return
    }
    const checked = values.map((result, position) => ({
      ...result,
      passed:
        !result.error && !result.limited && result.output.trim() === module.cases[position]?.output,
    }))
    setResults({ checked, check: job.check })
    setStatus(
      job.check
        ? `${checked.filter((entry) => entry.passed).length} dari ${checked.length} uji contoh cocok.`
        : checked[0].error
          ? 'Python menemukan kesalahan.'
          : 'Program selesai.',
    )
  }

  return (
    <div className="python-lab-module">
      {assignment && (
        <p className="python-lab-assignment">
          <Link to={`/student/classes#tugas-${assignment.id}`}>Kelas saya</Link> /{' '}
          {assignment.title}
        </p>
      )}
      <div className="python-lab-module-heading">
        <div>
          <p>
            Modul {index + 1} dari {pythonModules.length}
          </p>
          <h2>{module.title}</h2>
        </div>
        <p>{module.goal}</p>
      </div>
      <div className="python-lab-workspace">
        <article className="python-lab-instructions">
          <section>
            <h3>Pahami konsepnya</h3>
            <p>{module.explanation}</p>
            <a href="#materi-python" className="smp-reading-link">
              Baca materi lengkap
            </a>
          </section>
          <ol className="python-lab-steps">
            <li>
              <strong>Tebak</strong>
              <p>{module.predict}</p>
            </li>
            <li>
              <strong>Jalankan</strong>
              <p>Jalankan kode di tab Contoh. Bandingkan hasilnya dengan tebakanmu.</p>
              <details>
                <summary>Lihat hasil contoh</summary>
                <pre>{module.exampleOutput}</pre>
              </details>
            </li>
            <li>
              <strong>Jelaskan</strong>
              <p>{module.investigate}</p>
            </li>
            <li>
              <strong>Ubah</strong>
              <p>{module.modify}</p>
            </li>
            <li>
              <strong>Buat</strong>
              <p>{module.challenge}</p>
            </li>
          </ol>
          <button
            type="button"
            className="python-lab-text-button"
            onClick={() => {
              if (active !== 'challenge') {
                setActive('challenge')
                setResults(null)
                setStatus('')
              }
              editor.current?.focus()
            }}
            disabled={running}
          >
            Buka editor tantangan <ArrowRight size={17} />
          </button>
        </article>
        <section className="python-lab-editor" aria-label="Editor Python">
          <div className="python-lab-editor-head">
            <Code2 size={19} /> Editor Python
          </div>
          <div className="python-lab-modes" role="group" aria-label="Pilih kode">
            {[
              ['example', 'Contoh'],
              ['challenge', 'Tantangan'],
            ].map(([id, label]) => (
              <button
                key={id}
                disabled={running}
                type="button"
                aria-pressed={active === id}
                onClick={() => {
                  if (active === id) return
                  setActive(id)
                  setResults(null)
                  setStatus('')
                }}
              >
                {label}
              </button>
            ))}
          </div>
          <label className="python-lab-code-label" htmlFor="kode-python">
            Kode Python
          </label>
          <textarea
            ref={editor}
            id="kode-python"
            className="python-lab-code"
            value={isExample ? example : code}
            onChange={(event) => change('code', event.target.value)}
            maxLength={2400}
            aria-describedby="python-indent"
            disabled={running}
            spellCheck={false}
            autoCapitalize="off"
            autoComplete="off"
          />
          <p className="python-lab-inline-hint" id="python-indent">
            Gunakan empat spasi untuk baris di dalam blok.
          </p>
          <div className="python-lab-controls">
            <label htmlFor="input-python">
              Masukan program <small>Satu baris untuk setiap input().</small>
            </label>
            <textarea
              id="input-python"
              rows={2}
              value={isExample ? exampleInput : input}
              onChange={(event) => change('input', event.target.value)}
              maxLength={1000}
              spellCheck={false}
              disabled={running}
            />
            <div className="python-lab-buttons">
              {running ? (
                <Button onClick={() => finish('Program dihentikan.')}>
                  Hentikan <Square size={15} />
                </Button>
              ) : (
                <Button onClick={() => run()}>
                  Jalankan <Play size={15} />
                </Button>
              )}
              {!isExample && (
                <Button variant="secondary" disabled={running} onClick={() => run(true)}>
                  Uji contoh <FlaskConical size={16} />
                </Button>
              )}
            </div>
            <small>Browser perlu mengunduh mesin Python saat pertama kali menjalankan kode.</small>
          </div>
          <div className="python-lab-console">
            <h3>
              <Terminal size={17} /> Konsol
            </h3>
            <p role="status">{status || 'Hasil program akan tampil di sini.'}</p>
            {results?.checked.map((result, position) => (
              <div className="python-lab-result" key={position}>
                {results.check && (
                  <p className={result.passed ? 'python-pass' : 'python-try'}>
                    {result.passed && <Check size={15} />} Uji {position + 1} ·{' '}
                    {result.passed ? 'Cocok' : 'Coba lagi'}
                    {' · '}Masukan{' '}
                    {module.cases[position].input
                      ? module.cases[position].input.replaceAll('\n', ' / ')
                      : '(baris kosong)'}
                  </p>
                )}
                <pre>{result.output || (result.error ? '' : '(tidak ada keluaran)')}</pre>
                {result.error && <pre className="python-try">{result.error}</pre>}
                {result.limited && <p>Keluaran dipotong karena terlalu panjang.</p>}
                {results.check && !result.passed && (
                  <pre>{`Target:\n${module.cases[position].output}`}</pre>
                )}
              </div>
            ))}
          </div>
        </section>
      </div>
      {job && (
        <PythonRun
          key={job.id}
          job={job}
          onReady={() => setStatus('Menjalankan kode…')}
          onFinish={finish}
        />
      )}
      {assignment && (
        <SubmitPractice
          key={assignment.id}
          assignment={assignment}
          submission={submission}
          code={code}
        />
      )}
      <section id="materi-python" className="smp-reading" tabIndex={-1}>
        <h3>Materi lengkap</h3>
        <div className="computer-smp-content">
          {module.blocks.map(({ heading, body }) => (
            <section className="python-lab-instructions" key={heading}>
              <h4>{heading}</h4>
              <p>{body}</p>
            </section>
          ))}
          <SmpSources sources={module.sources} />
        </div>
      </section>
      <footer className="python-lab-footer">
        {next && (
          <Link to={`${pythonLabPath}/${next.slug}`}>
            Modul berikutnya <ArrowRight size={17} />
          </Link>
        )}
        <p>
          Pengayaan pemrograman teks untuk SMP, mengacu pada{' '}
          <a href="https://repositori.kemendikdasmen.go.id/33634/">Panduan Informatika Fase D</a>.
        </p>
      </footer>
    </div>
  )
}

function PythonRun({ job, onReady, onFinish }) {
  const iframe = useRef(null)
  const callbacks = useRef({ onReady, onFinish })
  callbacks.current = { onReady, onFinish }
  const connect = useRef(null)

  useEffect(() => {
    const channel = new MessageChannel()
    let timeout = setTimeout(
      () =>
        callbacks.current.onFinish(
          'Mesin Python belum dapat dimuat. Periksa koneksi dan coba lagi.',
        ),
      40000,
    )
    connect.current = () => {
      iframe.current?.contentWindow?.postMessage('python-lab', '*', [channel.port2])
      channel.port1.postMessage({ code: job.code, inputs: job.inputs })
    }
    channel.port1.onmessage = ({ data }) => {
      clearTimeout(timeout)
      if (data.type === 'ready') {
        callbacks.current.onReady()
        timeout = setTimeout(
          () =>
            callbacks.current.onFinish(
              'Program berhenti karena berjalan terlalu lama. Periksa perulangannya.',
            ),
          3500,
        )
      } else if (data.type === 'results') {
        callbacks.current.onFinish(null, data.results)
      } else {
        callbacks.current.onFinish(
          'Mesin Python gagal dijalankan. Muat ulang halaman atau coba browser lain.',
        )
      }
    }
    if (iframe.current?.dataset.loaded) connect.current()
    return () => {
      clearTimeout(timeout)
      channel.port1.close()
      connect.current = null
    }
  }, [job])

  return (
    <iframe
      ref={iframe}
      title="Mesin Python"
      src="/python-lab/runner.html"
      sandbox="allow-scripts"
      referrerPolicy="no-referrer"
      hidden
      onLoad={(event) => {
        event.currentTarget.dataset.loaded = 'true'
        connect.current?.()
      }}
    />
  )
}

function SubmitPractice({ assignment, submission, code }) {
  const { submitAssignment } = useLearning()
  const [reflection, setReflection] = useState('')
  const [feedback, setFeedback] = useState('')
  const [error, setError] = useState('')
  const [busy, setBusy] = useState(false)
  const graded = submission?.score != null
  const overdue = new Date(assignment.due_at).getTime() <= Date.now()
  return (
    <section className="python-lab-submit">
      <h3>Kumpulkan ke tutor</h3>
      <p>{assignment.instructions}</p>
      {graded ? (
        <Notice>
          Nilai {submission.score}/100 · {submission.feedback}
        </Notice>
      ) : overdue ? (
        <Notice>Tenggat tugas ini sudah lewat.</Notice>
      ) : (
        <form
          onSubmit={async (event) => {
            event.preventDefault()
            setFeedback('')
            setError('')
            if (busy) return
            if (!code.trim() || !reflection.trim()) {
              setError('Lengkapi kode tantangan dan refleksimu.')
              return
            }
            setBusy(true)
            try {
              await submitAssignment(
                assignment.id,
                `Kode Python\n${code}\n\nRefleksi\n${reflection.trim()}`,
                submission?.file_path || null,
              )
              setFeedback('Kode dan refleksi tersimpan. Tutor bisa meninjaunya dari ruang kelas.')
            } catch (err) {
              setError(err.message)
            } finally {
              setBusy(false)
            }
          }}
        >
          {submission && (
            <details>
              <summary>Lihat kiriman tersimpan</summary>
              <pre>{submission.answer}</pre>
            </details>
          )}
          <label htmlFor="python-refleksi">Refleksi</label>
          <p id="python-refleksi-hint">
            Tuliskan satu bagian kode yang kamu pahami dan satu masukan yang sudah kamu uji.
          </p>
          <textarea
            id="python-refleksi"
            aria-describedby="python-refleksi-hint"
            value={reflection}
            onChange={(event) => setReflection(event.target.value)}
            maxLength={500}
            required
            rows={3}
          />
          {feedback && <Notice>{feedback}</Notice>}
          {error && <Notice error>{error}</Notice>}
          <Button type="submit" disabled={busy}>
            {submission ? 'Perbarui kiriman' : 'Kirim kode tantangan'} <Send size={16} />
          </Button>
        </form>
      )}
    </section>
  )
}
