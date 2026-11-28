const prefix = 'petualangan-ilmu:quiz-draft:'
const draftKey = (actor, lessonId) => `${prefix}${actor}:${lessonId}`

export function readQuizDraft(actor, lessonId) {
  try {
    const draft = JSON.parse(window.sessionStorage.getItem(draftKey(actor, lessonId)))
    if (typeof draft?.attemptId === 'string' && Array.isArray(draft.questionIds)) return draft
  } catch {
    // Penyimpanan sementara bisa diblokir browser.
  }
  return null
}

export function saveQuizDraft(actor, lessonId, draft) {
  try {
    window.sessionStorage.setItem(draftKey(actor, lessonId), JSON.stringify(draft))
  } catch {
    // Murid masih dapat mengumpulkan kuis dari halaman saat ini.
  }
}

export function clearQuizDraft(actor, lessonId) {
  if (!actor) return
  try {
    const storage = window.sessionStorage
    if (lessonId) {
      storage.removeItem(draftKey(actor, lessonId))
      return
    }
    for (let index = storage.length - 1; index >= 0; index--) {
      const key = storage.key(index)
      if (key?.startsWith(draftKey(actor, ''))) storage.removeItem(key)
    }
  } catch {
    // Kuis dan tombol keluar tetap tersedia.
  }
}
