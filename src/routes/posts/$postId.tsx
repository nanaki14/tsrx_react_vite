import { createFileRoute, Link } from "@tanstack/react-router"
import { useQuery } from "@tanstack/react-query"
import { postQueryOptions, commentsQueryOptions } from "../../api/queries"
import { CommentList } from "../../components/CommentList.tsrx"
import { LoadingSpinner } from "../../components/LoadingSpinner.tsrx"

export const Route = createFileRoute("/posts/$postId")({
  loader: async ({ params, context: { queryClient } }) => {
    const id = Number(params.postId)
    await Promise.all([
      queryClient.ensureQueryData(postQueryOptions(id)),
      queryClient.ensureQueryData(commentsQueryOptions(id)),
    ])
  },
  component: PostDetailPage,
})

function PostDetailPage() {
  const { postId } = Route.useParams()
  const id = Number(postId)

  const { data: post, isPending: postPending } = useQuery(postQueryOptions(id))
  const { data: comments, isPending: commentsPending } = useQuery(
    commentsQueryOptions(id),
  )

  if (postPending) return <LoadingSpinner message="Loading post..." />

  return (
    <div>
      <Link to="/" className="back-link">
        ← Back to Posts
      </Link>

      {post && (
        <article className="post-detail">
          <h1>{post.title}</h1>
          <p>{post.body}</p>
        </article>
      )}

      {commentsPending ? (
        <LoadingSpinner message="Loading comments..." />
      ) : (
        <CommentList comments={comments ?? []} />
      )}
    </div>
  )
}
