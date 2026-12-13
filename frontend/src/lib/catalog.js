// Metadata tampilan saja. Modul ini tidak memuat soal atau kunci jawaban.
import { islandTheme } from './islandThemes.js'
export const smpGrades = [7, 8, 9]
export const schoolGrades = [1, 2, 3, 4, 5, 6, ...smpGrades]
export const computerSmpPath = '/komputer-smp'
export const pythonLabPath = '/pemrograman-smp'
export const isSmpSubject = ({ slug }) => slug === 'komputer' || slug === 'pemrograman-smp'
export const schoolGradeLabel = (grade) =>
  smpGrades.includes(Number(grade))
    ? `Kelas ${['VII', 'VIII', 'IX'][grade - 7]} SMP`
    : `Kelas ${grade} SD`
export const isProgramLesson = (grade, subject) =>
  Boolean(subject) && isSmpSubject(subject) === grade >= 7
export const avatars = [
  { id: 'fox', emoji: '🦊', label: 'Rubah penasaran' },
  { id: 'panda', emoji: '🐼', label: 'Panda penyabar' },
  { id: 'rabbit', emoji: '🐰', label: 'Kelinci ceria' },
  { id: 'tiger', emoji: '🐯', label: 'Harimau pemberani' },
  { id: 'kiki', emoji: '🐰', character: 'kiki', label: 'Kiki si Kelinci Cepat' },
  { id: 'momo', emoji: '🐼', character: 'momo', label: 'Momo si Panda Periang' },
  { id: 'piko', emoji: '🐧', character: 'piko', label: 'Piko si Pinguin Penjelajah' },
]
export const subjectAppearance = {
  matematika: { icon: 'calculator', color: 'mint', island: 'Pulau Angka' },
  'bahasa-indonesia': { icon: 'book', color: 'peach', island: 'Hutan Cerita' },
  ipas: { icon: 'leaf', color: 'lime', island: 'Kebun Penemuan' },
  pancasila: { icon: 'heart', color: 'pink', island: 'Desa Sahabat' },
  'bahasa-inggris': { icon: 'globe', color: 'blue', island: 'Teluk Bahasa' },
  'seni-budaya': { icon: 'palette', color: 'lavender', island: 'Bukit Kreasi' },
  komputer: { icon: 'book', color: 'blue', island: 'Komputer & Literasi Digital' },
  'pemrograman-smp': { icon: 'book', color: 'blue', island: 'Kelas Pemrograman SMP' },
}
export const decorateSubject = (subject) => ({
  icon: 'book',
  color: 'mint',
  island: subject.name,
  ...subjectAppearance[subject.slug],
  ...subject,
  ...(islandTheme(subject.slug).name
    ? { island: islandTheme(subject.slug).name, theme: islandTheme(subject.slug).id }
    : {}),
})
