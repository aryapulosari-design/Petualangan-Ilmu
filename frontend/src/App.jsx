import { Link, Outlet, Route, Routes, useLocation } from 'react-router-dom'
import AppLayout, { ScrollManager } from './layouts/AppLayout'
import LandingPage, { PublicCatalogPage } from './pages/LandingPage'
import AuthPage from './pages/auth/AuthPage'
import { PasswordPage, AuthCallbackPage } from './pages/auth/SupabaseAuthPage'
import AccountPage from './pages/AccountPage'
import ResourceLibraryPage from './pages/ResourceLibraryPage'
import PythonLabPage from './pages/PythonLabPage'
import ComputerSmpPage from './pages/ComputerSmpPage'
import { pythonLabPath } from './content/pythonSmp'
import { computerSmpPath } from './content/computerSmp'
import DashboardPage from './pages/student/DashboardPage'
import LessonPage from './pages/student/LessonPage'
import QuizPage, { QuizResultPage } from './pages/student/QuizPage'
import ClassesPage from './pages/student/ClassesPage'
import ProgressPage from './pages/student/ProgressPage'
import ProfilePage from './pages/student/ProfilePage'
import TutorPage from './pages/tutor/TutorPage'
import AdminPage from './pages/admin/AdminPage'
import ProtectedRoute from './components/ui/ProtectedRoute'
import { Brand, Button, EmptyState, LinkButton } from './components/ui/Primitives'
import { useLearning } from './context/LearningContext'
import { AdventureMotion } from './components/adventure/AdventureMotion'
import SoundToggle from './components/ui/SoundToggle'

export default function App() {
  const { pathname } = useLocation()
  const smpRoom = [pythonLabPath, computerSmpPath].some(
    (path) => pathname === path || pathname.startsWith(`${path}/`),
  )
  return (
    <AdventureMotion>
      <ScrollManager />
      {!smpRoom && <SoundToggle />}
      <Routes>
        <Route element={<CatalogRoute />}>
          <Route path="/" element={<LandingPage />} />
          <Route path="/sumber-belajar" element={<ResourceLibraryPage />} />
          <Route path="/jelajah/:subjectSlug" element={<PublicCatalogPage />} />
        </Route>
        <Route path={`${pythonLabPath}/:moduleSlug?`} element={<PythonLabPage />} />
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
