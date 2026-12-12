import assert from 'node:assert/strict'
import { setTimeout } from 'node:timers/promises'
import { act } from 'react'

export async function waitForPage() {
  const deadline = Date.now() + 5000
  while (document.querySelector('main[role="status"]')?.textContent.trim() === 'Memuat halaman…') {
    assert.ok(Date.now() < deadline, 'Halaman belum selesai dimuat.')
    await act(async () => setTimeout(10))
  }
}
