import { schoolGradeLabel, schoolGrades } from '../../lib/catalog'
import { useState } from 'react'
import { Link, Navigate, useLocation, useNavigate } from 'react-router-dom'
import { Brand, Button, Field, Notice, LinkButton } from '../../components/ui/Primitives'
import { useLearning } from '../../context/LearningContext'
import { loginDestination } from '../../lib/loginDestination'

const authMessages = {
  invalid_credentials:
    'Email atau kata sandi belum cocok. Periksa kembali atau gunakan Lupa kata sandi.',
  email_not_confirmed: 'Konfirmasi email dulu sebelum masuk. Periksa kotak masuk dan folder spam.',
  over_email_send_rate_limit: 'Tunggu sebentar sebelum meminta email lagi.',
  over_request_rate_limit: 'Terlalu banyak percobaan. Tunggu sebentar, lalu coba lagi.',
  weak_password: 'Pilih kata sandi yang lebih kuat, misalnya frasa panjang yang mudah kamu ingat.',
}

export default function SupabaseAuthPage({ register = false }) {
  const { session, signIn, signUp } = useLearning()
  const navigate = useNavigate()
  const { state } = useLocation()
  const [email, setEmail] = useState('')
  const [password, setPassword] = useState('')
  const [showPassword, setShowPassword] = useState(false)
  const [name, setName] = useState('')
  const [grade, setGrade] = useState('')
  const [busy, setBusy] = useState(false)
  const [error, setError] = useState('')
  const [checkEmail, setCheckEmail] = useState(false)
  if (session) return <Navigate to={loginDestination(session.role, state?.from)} replace />
  async function submit(event) {
    event.preventDefault()
    if (busy) return
    setError('')
    if (register && !name.trim()) {
      setError('Isi nama panggilanmu.')
      return
    }
    if (register && !schoolGrades.includes(Number(grade))) {
      setError('Pilih kelasmu.')
      return
    }
    setBusy(true)
    try {
      if (register) {
        const result = await signUp(
          email.trim(),
          password,
          { display_name: name.trim(), grade: Number(grade) },
          `${window.location.origin}/auth/callback`,
        )
        if (result.session) navigate(loginDestination('student', state?.from), { replace: true })
        else setCheckEmail(true)
        setPassword('')
        setShowPassword(false)
      } else {
        await signIn(email.trim(), password)
        setPassword('')
      }
    } catch (err) {
      if (register && ['user_already_exists', 'email_exists'].includes(err.code)) {
        setCheckEmail(true)
        setPassword('')
        setShowPassword(false)
      } else {
        setError(
          authMessages[err.code] || 'Belum bisa melanjutkan. Periksa koneksi, lalu coba lagi.',
        )
      }
    } finally {
      setBusy(false)
    }
  }
  return (
    <main className="standalone auth-form">
      <Brand />
      <h1>{checkEmail ? 'Cek emailmu' : register ? 'Daftar akun' : 'Masuk'}</h1>
      {checkEmail ? (
        <>
          <Notice>
            Periksa kotak masuk dan folder spam di <strong>{email.trim()}</strong>. Buka tautan
            konfirmasi dari browser ini. Jika sudah punya akun, kamu bisa langsung masuk.
          </Notice>
          <div className="row wrap gap-sm">
            <LinkButton to="/login" state={state}>
              Ke halaman masuk
            </LinkButton>
            <Button variant="secondary" onClick={() => setCheckEmail(false)}>
              Ubah email
            </Button>
          </div>
        </>
      ) : (
        <>
          <p className="muted">
            {register
              ? 'Gunakan email yang didampingi orang tua atau wali.'
              : 'Masuk untuk melanjutkan progres belajarmu.'}
          </p>
          <form onSubmit={submit}>
            {register && (
              <>
                <Field label="Nama panggilan">
                  <input
                    name="nickname"
                    value={name}
                    onChange={(e) => setName(e.target.value)}
                    maxLength={24}
                    required
                    autoComplete="nickname"
                  />
                </Field>
                <Field label="Kelas">
                  <select
                    name="grade"
                    value={grade}
                    onChange={(e) => setGrade(e.target.value)}
                    required
                  >
                    <option value="" disabled>
                      Pilih kelas
                    </option>
                    {schoolGrades.map((g) => (
                      <option key={g} value={g}>
                        {schoolGradeLabel(g)}
                      </option>
                    ))}
                  </select>
                </Field>
              </>
            )}
            <Field label="Email">
              <input
                type="email"
                name="email"
                value={email}
                onChange={(e) => setEmail(e.target.value)}
                required
                autoComplete="username"
                maxLength={254}
              />
            </Field>
            <Field
              label="Kata sandi"
              hint={register ? 'Minimal 8 karakter. Kamu bisa memakai frasa panjang.' : undefined}
            >
              <input
                type={showPassword ? 'text' : 'password'}
                name="password"
                value={password}
                onChange={(e) => setPassword(e.target.value)}
                required
                minLength={register ? 8 : undefined}
                spellCheck={false}
                autoCapitalize="none"
                autoComplete={register ? 'new-password' : 'current-password'}
              />
            </Field>
            <label className="review-confirm">
              <input
                type="checkbox"
                checked={showPassword}
                onChange={(e) => setShowPassword(e.target.checked)}
              />
              Tampilkan kata sandi
            </label>
            {error && <Notice error>{error}</Notice>}
            <Button disabled={busy} type="submit" className="full-width">
              {busy ? 'Mohon tunggu…' : register ? 'Daftar akun' : 'Masuk'}
            </Button>
          </form>
          <p className="auth-switch">
            <Link to={register ? '/login' : '/register'} state={state}>
              {register ? 'Sudah punya akun? Masuk' : 'Belum punya akun? Daftar'}
            </Link>
          </p>
          {!register && (
            <p className="auth-switch">
              <Link to="/forgot-password">Lupa kata sandi?</Link>
            </p>
          )}
        </>
      )}
      <p className="auth-switch">
        <Link to="/">Kembali ke beranda</Link>
      </p>
    </main>
  )
}

export function PasswordPage({ reset = false }) {
  const { mode, session, resetPassword, updatePassword } = useLearning()
  const [email, setEmail] = useState(''),
    [password, setPassword] = useState(''),
    [repeat, setRepeat] = useState('')
  const [busy, setBusy] = useState(false),
    [error, setError] = useState(''),
    [message, setMessage] = useState('')
  if (mode === 'demo')
    return (
      <main className="standalone">
        <h1>Pemulihan akun</h1>
        <Notice>
          Fitur email pemulihan tersedia pada mode Supabase. Demo tidak menyimpan kata sandi.
        </Notice>
        <LinkButton to="/login">Kembali ke demo</LinkButton>
      </main>
    )
  async function submit(event) {
    event.preventDefault()
    setError('')
    setMessage('')
    if (reset && password !== repeat) {
      setError('Kedua kata sandi harus sama.')
      return
    }
    setBusy(true)
    try {
      if (reset) {
        await updatePassword(password)
        setMessage('Kata sandi diperbarui.')
        setPassword('')
        setRepeat('')
      } else {
        await resetPassword(email.trim(), `${window.location.origin}/reset-password`)
        setMessage('Jika email terdaftar, tautan pemulihan akan dikirim. Periksa kotak masuk.')
      }
    } catch (err) {
      setError(err.message)
    } finally {
      setBusy(false)
    }
  }
  return (
    <main className="standalone auth-form">
      <Brand />
      <h1>{reset ? 'Atur kata sandi baru' : 'Pulihkan akunmu'}</h1>
      {reset && !session ? (
        <Notice>Buka tautan pemulihan dari email terlebih dahulu, atau masuk ke akunmu.</Notice>
      ) : (
        <form onSubmit={submit}>
          {reset ? (
            <>
              <Field label="Kata sandi baru">
                <input
                  type="password"
                  required
                  minLength={8}
                  value={password}
                  onChange={(e) => setPassword(e.target.value)}
                  autoComplete="new-password"
                />
              </Field>
              <Field label="Ulangi kata sandi baru">
                <input
                  type="password"
                  required
                  minLength={8}
                  value={repeat}
                  onChange={(e) => setRepeat(e.target.value)}
                  autoComplete="new-password"
                />
              </Field>
            </>
          ) : (
            <Field label="Email akun">
              <input
                type="email"
                required
                value={email}
                onChange={(e) => setEmail(e.target.value)}
                autoComplete="email"
              />
            </Field>
          )}
          {error && <Notice error>{error}</Notice>}
          {message && <Notice>{message}</Notice>}
          <Button type="submit" disabled={busy}>
            {busy ? 'Mohon tunggu…' : reset ? 'Simpan kata sandi' : 'Kirim tautan pemulihan'}
          </Button>
        </form>
      )}
      <p className="auth-switch">
        <Link to="/login">Kembali ke halaman masuk</Link>
      </p>
    </main>
  )
}

export function AuthCallbackPage() {
  const { session, storageNotice, recovery } = useLearning()
  if (session) return <Navigate to={recovery ? '/reset-password' : `/${session.role}`} replace />
  return (
    <main className="standalone">
      <h1>Lanjutkan ke akunmu</h1>
      {storageNotice && <Notice error>{storageNotice}</Notice>}
      <p>
        Silakan masuk untuk melanjutkan. Jika tautan email sudah kedaluwarsa, minta tautan baru
        melalui halaman pemulihan.
      </p>
      <LinkButton to="/login">Masuk</LinkButton>
    </main>
  )
}
