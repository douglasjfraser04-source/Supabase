import SwiftUI

struct Post: Identifiable, Decodable {
    let id: UUID
    let author_id: UUID
    let content: String
    let image_url: String?
    let created_at: String
}

struct FeedView: View {
    @State private var posts: [Post] = []
    @State private var newPost = ""
    @State private var errorMessage: String?

    var body: some View {
        NavigationStack {
            VStack(spacing: 12) {
                HStack {
                    TextField("What's on your mind?", text: $newPost, axis: .vertical)
                        .textFieldStyle(.roundedBorder)
                    Button("Post") { Task { await createPost() } }
                        .buttonStyle(.borderedProminent)
                        .disabled(Validation.postContentError(newPost) != nil)
                }
                .padding(.horizontal)
                if let error = errorMessage {
                    Text(error).foregroundStyle(.red).font(.footnote)
                }
                List(posts) { post in
                    VStack(alignment: .leading, spacing: 4) {
                        Text(post.content)
                        Text(post.created_at).font(.caption).foregroundStyle(.secondary)
                    }
                }
            }
            .navigationTitle("Feed")
            .task { await loadPosts() }
        }
    }

    private func loadPosts() async {
        do {
            posts = try await SupabaseClientFactory.shared.database
                .from("posts")
                .select()
                .order("created_at", ascending: false)
                .limit(50)
                .execute().value
        } catch {
            errorMessage = error.localizedDescription
        }
    }

    private func createPost() async {
        guard Validation.postContentError(newPost) == nil else { return }
        do {
            let session = try await SupabaseClientFactory.shared.auth.session()
            try await SupabaseClientFactory.shared.database
                .from("posts")
                .insert(["author_id": AnyJSON.string(session.user.id.uuidString),
                         "content": AnyJSON.string(newPost.trimmingCharacters(in: .whitespacesAndNewlines))])
                .execute()
            newPost = ""
            await loadPosts()
        } catch {
            errorMessage = error.localizedDescription
        }
    }
}

#Preview { FeedView() }
