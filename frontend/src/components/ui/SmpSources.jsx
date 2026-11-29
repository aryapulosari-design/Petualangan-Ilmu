export default function SmpSources({ sources }) {
  return (
    <section className="python-lab-instructions smp-sources">
      <h3>Bacaan rujukan</h3>
      <ul>
        {sources.map(({ title, url }) => (
          <li key={url}>
            <a href={url}>{title}</a>
          </li>
        ))}
      </ul>
    </section>
  )
}
