export function loginDestination(role, from) {
  const home = `/${role}`
  if (typeof from !== 'string' || from.includes('\\')) return home
  const pathname = from.split(/[?#]/, 1)[0]
  if (pathname === '/account') return from
  if (pathname === home || pathname.startsWith(`${home}/`)) return from
  return home
}
