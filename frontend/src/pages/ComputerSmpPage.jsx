import { Link, Navigate, useParams } from 'react-router-dom'
import { ArrowLeft, ArrowRight, BookOpen, Monitor } from 'lucide-react'
import { Brand, LinkButton } from '../components/ui/Primitives'
import SmpSources from '../components/ui/SmpSources'
import { useLearning } from '../context/LearningContext'
import { computerModules, computerSmpPath } from '../content/computerSmp'
import { pythonLabPath } from '../content/pythonSmp'
import './pythonLab.css'

export default function ComputerSmpPage() {
  const { moduleSlug } = useParams()
  const { session, getLesson, mode } = useLearning()
  const module = moduleSlug
    ? computerModules.find((entry) => entry.slug === moduleSlug)
    : computerModules[0]
  if (!module) return <Navigate to={computerSmpPath} replace />
  const index = computerModules.indexOf(module)
  const next = computerModules[index + 1]
  const classLesson = getLesson(module.slug)
  return (
    <div className="python-lab">
      <a className="skip-link" href="#isi-komputer">
        Langsung ke isi
      </a>
      <header className="python-lab-top">
        <Brand />
        <div className="row wrap gap-sm">
          <Link to={session ? `/${session.role}` : '/'} className="python-lab-back">
            <ArrowLeft size={16} /> {session ? 'Ruang belajar' : 'Beranda'}
          </Link>
          <Link to={pythonLabPath} className="python-lab-back">
            Kelas Python <ArrowRight size={16} />
          </Link>
        </div>
      </header>
      <main id="isi-komputer" className="python-lab-main">
        <header className="python-lab-hero">
          <p>
            <Monitor size={17} /> Kelas VII SMP <span aria-hidden="true">/</span> Pengayaan Fase D
          </p>
          <h1>Komputer &amp; Literasi Digital</h1>
          <p>
            Bandingkan spesifikasi, kelola berkas proyek, dan ambil keputusan yang melindungi akun.
          </p>
        </header>
        <div className="python-lab-layout">
          <nav className="python-lab-nav" aria-label="Modul Komputer">
            <h2>
              <BookOpen size={17} /> Modul belajar
            </h2>
            <ol>
              {computerModules.map((entry, position) => (
                <li key={entry.slug}>
                  <Link
                    to={`${computerSmpPath}/${entry.slug}`}
                    aria-current={entry === module ? 'page' : undefined}
                  >
                    <span aria-hidden="true">{position + 1}</span>
                    {entry.title}
                  </Link>
                </li>
              ))}
            </ol>
          </nav>
          <article className="computer-smp-module">
            <header className="python-lab-module-heading">
              <div>
                <p>
                  Modul {index + 1} dari {computerModules.length}
                </p>
                <h2>{module.title}</h2>
              </div>
              <p>{module.goal}</p>
            </header>
            <div className="computer-smp-content">
              {module.blocks.map((block) => (
                <section className="python-lab-instructions" key={block.heading}>
                  <h3>{block.heading}</h3>
                  <p>{block.body}</p>
                </section>
              ))}
              <section className="python-lab-instructions">
                <h3>Latihan</h3>
                <p>{module.task}</p>
                <details key={module.slug}>
                  <summary>Bandingkan alasanmu</summary>
                  <p>{module.check}</p>
                </details>
              </section>
              <SmpSources sources={module.sources} />
            </div>
            {session?.role === 'student' &&
              classLesson &&
              (mode === 'demo' || classLesson.status === 'published') && (
                <LinkButton to={`/student/lesson/${module.slug}`}>
                  Buka materi kelas dan kuis
                </LinkButton>
              )}
            <footer className="python-lab-footer">
              {next && (
                <Link to={`${computerSmpPath}/${next.slug}`}>
                  Modul berikutnya <ArrowRight size={17} />
                </Link>
              )}
              <p>
                Pengayaan kelas VII dengan rujukan{' '}
                <a href="https://repositori.kemendikdasmen.go.id/33634/">
                  Panduan Informatika Fase D
                </a>
                .
              </p>
            </footer>
          </article>
        </div>
      </main>
    </div>
  )
}
