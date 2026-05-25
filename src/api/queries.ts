import { queryOptions } from "@tanstack/react-query"
import type { Comment, Post } from "./types"

const BASE = "https://jsonplaceholder.typicode.com"

export const postsQueryOptions = queryOptions({
  queryKey: ["posts"],
  queryFn: async (): Promise<Post[]> => {
    const res = await fetch(`${BASE}/posts`)
    if (!res.ok) throw new Error("Failed to fetch posts")
    return res.json()
  },
})

export const postQueryOptions = (postId: number) =>
  queryOptions({
    queryKey: ["posts", postId],
    queryFn: async (): Promise<Post> => {
      const res = await fetch(`${BASE}/posts/${postId}`)
      if (!res.ok) throw new Error(`Failed to fetch post ${postId}`)
      return res.json()
    },
  })

export const commentsQueryOptions = (postId: number) =>
  queryOptions({
    queryKey: ["posts", postId, "comments"],
    queryFn: async (): Promise<Comment[]> => {
      const res = await fetch(`${BASE}/posts/${postId}/comments`)
      if (!res.ok) throw new Error(`Failed to fetch comments for post ${postId}`)
      return res.json()
    },
  })
