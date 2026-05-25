import { useState } from "react"
import type { Post } from "../api/types"

// PostCard demonstrates TSRX features:
//   - `component` keyword (no return statement needed)
//   - `if/else` for conditional rendering
//   - `useState` hook co-located with the template it controls
//   - Scoped `<style>` block (class → className is auto-rewritten)

export component PostCard({
  post,
  onView,
}: {
  post: Post
  onView: (id: number) => void
}) {
  const [expanded, setExpanded] = useState(false)

  <article class="card">
    <span class="card-id">{"No."}{post.id}</span>
    <h2 class="card-title">{post.title}</h2>

    if (expanded) {
      <p class="card-body">{post.body}</p>
      <button class="btn btn-ghost" onClick={() => setExpanded(false)}>
        {"Collapse ▲"}
      </button>
    } else {
      <button class="btn btn-ghost" onClick={() => setExpanded(true)}>
        {"Read more ▼"}
      </button>
    }

    <footer class="card-footer">
      <button class="btn btn-primary" onClick={() => onView(post.id)}>
        {"View Details →"}
      </button>
    </footer>
  </article>

  <style>
    .card {
      background: #fff;
      border-radius: 10px;
      padding: 1.5rem;
      box-shadow: 0 2px 6px rgba(0, 0, 0, 0.07);
      display: flex;
      flex-direction: column;
      gap: 0.75rem;
      transition: box-shadow 0.2s;
    }
    .card:hover {
      box-shadow: 0 4px 14px rgba(0, 0, 0, 0.12);
    }
    .card-id {
      font-size: 0.75rem;
      color: #9aa5b8;
      font-weight: 600;
    }
    .card-title {
      font-size: 0.95rem;
      font-weight: 600;
      text-transform: capitalize;
      color: #1a1a2e;
      margin: 0;
      line-height: 1.4;
    }
    .card-body {
      font-size: 0.875rem;
      color: #666;
      line-height: 1.65;
      margin: 0;
    }
    .card-footer {
      margin-top: auto;
      padding-top: 0.5rem;
    }
    .btn {
      display: inline-block;
      padding: 0.45rem 0.9rem;
      border-radius: 6px;
      font-size: 0.85rem;
      font-weight: 500;
      cursor: pointer;
      border: none;
    }
    .btn-primary {
      background: #4a6fa5;
      color: #fff;
    }
    .btn-primary:hover {
      background: #3d5d8f;
    }
    .btn-ghost {
      background: transparent;
      color: #4a6fa5;
      padding: 0.3rem 0;
      font-size: 0.8rem;
    }
    .btn-ghost:hover {
      text-decoration: underline;
    }
  </style>
}
