import { createFileRoute, useNavigate } from "@tanstack/react-router"
import { useQuery } from "@tanstack/react-query"
import { postsQueryOptions } from "../api/queries"
import { PostCard } from "../components/PostCard.tsrx"
import { LoadingSpinner } from "../components/LoadingSpinner.tsrx"

export const Route = createFileRoute("/")({
  loader: ({ context: { queryClient } }) =>
    queryClient.ensureQueryData(postsQueryOptions),
  component: HomePage,
})

function HomePage() {
  const navigate = useNavigate()
  const { data: posts, isPending, isError, error } = useQuery(postsQueryOptions)

  if (isPending) return <LoadingSpinner message="Loading posts..." />

  if (isError)
    return (
      <div>
        <h2>Failed to load posts</h2>
        <p>{String(error)}</p>
      </div>
    )

  const handleView = (id: number) => {
    navigate({ to: "/posts/$postId", params: { postId: String(id) } })
  }

  return (
    <div>
      <h1 className="page-title">Latest Posts</h1>
      <div className="posts-grid">
        {posts?.map((post) => (
          <PostCard key={post.id} post={post} onView={handleView} />
        ))}
      </div>
    </div>
  )
}
