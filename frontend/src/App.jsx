import { lazy, Suspense } from 'react'
import { Link, Outlet, Route, Routes, useLocation } from 'react-router-dom'
import AppLayout, { ScrollManager } from './layouts/AppLayout'
import LandingPage, { PublicCatalogPage } from './pages/LandingPage'
import AuthPage from './pages/auth/AuthPage'
import { PasswordPage, AuthCallbackPage } from './pages/auth/SupabaseAuthPage'
import AccountPage from './pages/AccountPage'
import { computerSmpPath, pythonLabPath } from './lib/catalog'
import DashboardPage from './pages/student/DashboardPage'
import QuizPage, { QuizResultPage } from './pages/student/QuizPage'
import ProgressPage from './pages/student/ProgressPage'
import ProfilePage from './pages/student/ProfilePage'
import ProtectedRoute from './components/ui/ProtectedRoute'
import { Brand, Button, EmptyState, LinkButton } from './components/ui/Primitives'
import { useLearning } from './context/LearningContext'
import { AdventureMotion } from './components/adventure/AdventureMotion'
import SoundToggle from './components/ui/SoundToggle'

const ResourceLibraryPage = lazy(() => import('./pages/ResourceLibraryPage'))
const PythonLabPage = lazy(() => import('./pages/PythonLabPage'))
const ComputerSmpPage = lazy(() => import('./pages/ComputerSmpPage'))
const LessonPage = lazy(() => import('./pages/student/LessonPage'))
const ClassesPage = lazy(() => import('./pages/student/ClassesPage'))
const TutorPage = lazy(() => import('./pages/tutor/TutorPage'))
const AdminPage = lazy(() => import('./pages/admin/AdminPage'))

export default function App() {
  const { pathname } = useLocation()
  const { session } = useLearning()
  const computerRoom = pathname === computerSmpPath || pathname.startsWith(`${computerSmpPath}/`)
  return (
    <AdventureMotion>
      <ScrollManager />
      {!computerRoom && <SoundToggle />}
      <Suspense
        fallback={
          <main className="standalone" role="status">
            Memuat halaman…
          </main>
        }
      >
        <Routes>
          <Route element={<CatalogRoute />}>
            <Route path="/" element={<LandingPage />} />
            <Route path="/sumber-belajar" element={<ResourceLibraryPage />} />
            <Route path="/jelajah/:subjectSlug" element={<PublicCatalogPage />} />
          </Route>
          <Route element={session ? <AppLayout /> : <Outlet />}>
            <Route path={`${pythonLabPath}/:moduleSlug?`} element={<PythonLabPage />} />
          </Route>
          <Route path={`${computerSmpPath}/:moduleSlug?`} element={<ComputerSmpPage />} />
          <Route path="/login" element={<AuthPage key="login" />} />
          <Route path="/register" element={<AuthPage key="register" register />} />
          <Route path="/forgot-password" element={<PasswordPage />} />
          <Route path="/reset-password" element={<PasswordPage reset />} />
          <Route path="/auth/callback" element={<AuthCallbackPage />} />
          <Route element={<ProtectedRoute />}>
            <Route element={<AppLayout />}>
              <Route path="/account" element={<AccountPage />} />
            </Route>
          </Route>
          <Route element={<ProtectedRoute role="student" />}>
            <Route element={<AppLayout />}>
              <Route element={<CatalogRoute />}>
                <Route path="/student" element={<DashboardPage />} />
                <Route path="/student/lesson/:slug" element={<LessonPage />} />
                <Route path="/student/quiz/:lessonId" element={<QuizPage />} />
                <Route
                  path="/student/quiz/:lessonId/result/:attemptId"
                  element={<QuizResultPage />}
                />
              </Route>
              <Route path="/student/classes" element={<ClassesPage />} />
              <Route path="/student/progress" element={<ProgressPage />} />
              <Route path="/student/profile" element={<ProfilePage />} />
            </Route>
          </Route>
          <Route element={<ProtectedRoute role="tutor" />}>
            <Route element={<AppLayout />}>
              <Route element={<CatalogRoute />}>
                <Route path="/tutor" element={<TutorPage />} />
              </Route>
            </Route>
          </Route>
          <Route element={<ProtectedRoute role="admin" />}>
            <Route element={<AppLayout />}>
              <Route element={<CatalogRoute />}>
                <Route path="/admin" element={<AdminPage />} />
              </Route>
            </Route>
          </Route>
          <Route
            path="*"
            element={
              <main className="standalone">
                <Brand />
                <EmptyState
                  title="Sepertinya kita mengambil jalan lain"
                  action={<LinkButton to="/">Kembali ke beranda</LinkButton>}
                >
                  Halaman ini belum ada. Peta petualanganmu masih menunggu.
                </EmptyState>
              </main>
            }
          />
        </Routes>
      </Suspense>
    </AdventureMotion>
  )
}

function CatalogRoute() {
  const { catalogPending, catalogError, refreshCatalog, session } = useLearning()
  if (catalogPending)
    return (
      <p className="standalone" role="status">
        Memuat katalog belajar…
      </p>
    )
  if (catalogError)
    return (
      <div className="standalone">
        <h1>Data belum dapat dimuat</h1>
        <p role="alert">Katalog belajar belum tersedia. Coba lagi sebentar lagi.</p>
        <Button onClick={refreshCatalog}>Coba lagi</Button>
        {!session && <Link to="/login">Masuk ke akun</Link>}
      </div>
    )
  return <Outlet />
}
