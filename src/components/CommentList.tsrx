import type { Comment } from "../api/types"

// CommentList demonstrates TSRX features:
//   - `for...of` with `key` clause (replaces .map + key prop)
//   - `index` clause for per-item numbering
//   - Scoped styles

export component CommentList({ comments }: { comments: Comment[] }) {
  <section class="comments">
    <h3 class="comments-heading">
      {"Comments ("}{comments.length}{")"}
    </h3>

    if (comments.length === 0) {
      <p class="comments-empty">{"No comments yet."}</p>
    } else {
      <ol class="comments-list">
        for (const comment of comments; index i; key comment.id) {
          <li class="comment">
            <header class="comment-header">
              <span class="comment-num">{i + 1}</span>
              <strong class="comment-name">{comment.name}</strong>
              <a class="comment-email" href={`mailto:${comment.email}`}>
                {comment.email}
              </a>
            </header>
            <p class="comment-body">{comment.body}</p>
          </li>
        }
      </ol>
    }
  </section>

  <style>
    .comments {
      margin-top: 2rem;
    }
    .comments-heading {
      font-size: 1.15rem;
      font-weight: 700;
      color: #1a1a2e;
      margin: 0 0 1rem;
    }
    .comments-empty {
      color: #9aa5b8;
      font-style: italic;
    }
    .comments-list {
      list-style: none;
      padding: 0;
      margin: 0;
      display: flex;
      flex-direction: column;
      gap: 1rem;
    }
    .comment {
      background: #fff;
      border-radius: 8px;
      padding: 1rem 1.25rem;
      box-shadow: 0 1px 4px rgba(0, 0, 0, 0.06);
      border-left: 3px solid #4a6fa5;
    }
    .comment-header {
      display: flex;
      align-items: baseline;
      flex-wrap: wrap;
      gap: 0.5rem;
      margin-bottom: 0.5rem;
    }
    .comment-num {
      font-size: 0.75rem;
      color: #9aa5b8;
      font-weight: 700;
      background: #f0f2f5;
      border-radius: 99px;
      padding: 0.1rem 0.5rem;
    }
    .comment-name {
      font-size: 0.875rem;
      color: #1a1a2e;
    }
    .comment-email {
      font-size: 0.8rem;
      color: #4a6fa5;
      text-decoration: none;
    }
    .comment-email:hover {
      text-decoration: underline;
    }
    .comment-body {
      font-size: 0.875rem;
      color: #555;
      line-height: 1.6;
      margin: 0;
    }
  </style>
}
