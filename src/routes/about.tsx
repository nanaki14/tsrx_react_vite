import { createFileRoute } from "@tanstack/react-router"

export const Route = createFileRoute("/about")({
  component: AboutPage,
})

const techStack = [
  { name: "TSRX", desc: "TypeScript language extension — component keyword, if/else rendering, for...of with key, scoped styles" },
  { name: "React 19", desc: "UI library — TSRX compiles to React components" },
  { name: "Vite 8", desc: "Build tool with OXC-powered transforms" },
  { name: "TanStack Router", desc: "Type-safe file-based routing with loader preloading" },
  { name: "TanStack Query", desc: "Async state management with caching & devtools" },
  { name: "oxlint", desc: "OXC-based linter — up to 50× faster than ESLint" },
  { name: "oxfmt", desc: "OXC-based formatter — Prettier-compatible, 30× faster" },
  { name: "pnpm", desc: "Fast, disk-efficient package manager" },
  { name: "TypeScript 6", desc: "Static type checking" },
]

function AboutPage() {
  return (
    <div className="about-section">
      <h1>About this app</h1>
      <p>
        A sample <strong>Posts Explorer</strong> built to showcase TSRX — a
        TypeScript language extension that adds first-class UI syntax to{" "}
        <code>.tsrx</code> files.
      </p>
      <p>
        Data is fetched from{" "}
        <a
          href="https://jsonplaceholder.typicode.com"
          target="_blank"
          rel="noreferrer"
        >
          JSONPlaceholder
        </a>
        . Explore the source in <code>src/components/*.tsrx</code> to see TSRX
        in action.
      </p>
      <ul className="tech-list">
        {techStack.map(({ name, desc }) => (
          <li key={name}>
            <strong>{name}</strong> — {desc}
          </li>
        ))}
      </ul>
    </div>
  )
}
