import { useEffect, useState } from 'react'
import { useLearning } from './LearningContext'

export function useLessonContent(lesson) {
  const { loadLessonContent, session } = useLearning()
  const id = lesson?.id
  const actor = session?.user_id
  const [result, setResult] = useState(null)
  const [retry, setRetry] = useState(0)

  useEffect(() => {
    if (!id || !loadLessonContent) return
    let active = true
    loadLessonContent(id).then(
      (content) => active && setResult({ id, actor, retry, content }),
      () => active && setResult({ id, actor, retry, error: true }),
    )
    return () => {
      active = false
    }
  }, [id, actor, retry, loadLessonContent])

  if (!loadLessonContent) return { content: lesson?.content }
  if (result?.id !== id || result?.actor !== actor || result?.retry !== retry)
    return { loading: Boolean(id) }
  return { ...result, retryContent: () => setRetry((value) => value + 1) }
}
