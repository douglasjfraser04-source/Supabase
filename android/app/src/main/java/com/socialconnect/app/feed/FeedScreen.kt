package com.socialconnect.app.feed

import androidx.compose.foundation.layout.Column
import androidx.compose.foundation.layout.Row
import androidx.compose.foundation.layout.Spacer
import androidx.compose.foundation.layout.fillMaxSize
import androidx.compose.foundation.layout.fillMaxWidth
import androidx.compose.foundation.layout.height
import androidx.compose.foundation.layout.padding
import androidx.compose.foundation.lazy.LazyColumn
import androidx.compose.foundation.lazy.items
import androidx.compose.material3.Button
import androidx.compose.material3.Card
import androidx.compose.material3.MaterialTheme
import androidx.compose.material3.OutlinedTextField
import androidx.compose.material3.Text
import androidx.compose.runtime.Composable
import androidx.compose.runtime.LaunchedEffect
import androidx.compose.runtime.getValue
import androidx.compose.runtime.mutableStateOf
import androidx.compose.runtime.remember
import androidx.compose.runtime.rememberCoroutineScope
import androidx.compose.runtime.setValue
import androidx.compose.ui.Modifier
import androidx.compose.ui.unit.dp
import com.socialconnect.app.core.Supabase
import com.socialconnect.app.core.Validation
import io.github.jan.supabase.auth.auth
import io.github.jan.supabase.postgrest.postgrest
import io.github.jan.supabase.postgrest.query.Order
import io.github.jan.supabase.postgrest.result.decodeList
import kotlinx.coroutines.launch
import kotlinx.serialization.Serializable

@Serializable
data class Post(val id: String, val author_id: String, val content: String, val image_url: String? = null, val created_at: String)

@Serializable
data class NewPost(val author_id: String, val content: String)

@Composable
fun FeedScreen() {
    var posts by remember { mutableStateOf<List<Post>>(emptyList()) }
    var newPost by remember { mutableStateOf("") }
    var error by remember { mutableStateOf<String?>(null) }
    val scope = rememberCoroutineScope()

    suspend fun load() {
        try {
            posts = Supabase.client.postgrest["posts"].select {
                order("created_at", Order.Direction.DESC)
                limit(50)
            }.decodeList<Post>()
        } catch (e: Exception) {
            error = e.message
        }
    }

    LaunchedEffect(Unit) { load() }

    Column(Modifier.fillMaxSize().padding(16.dp)) {
        Text("Feed", style = MaterialTheme.typography.headlineMedium)
        Spacer(Modifier.height(12.dp))
        Row {
            OutlinedTextField(newPost, { newPost = it }, label = { Text("What's on your mind?") }, modifier = Modifier.weight(1f))
            Spacer(Modifier.padding(4.dp))
            Button(
                onClick = {
                    if (Validation.postContentError(newPost) != null) return@Button
                    scope.launch {
                        try {
                            val userId = Supabase.client.auth.currentUserOrNull()?.id ?: return@launch
                            Supabase.client.postgrest["posts"].insert {
                                setBody(NewPost(author_id = userId, content = newPost.trim()))
                            }
                            newPost = ""
                            load()
                        } catch (e: Exception) {
                            error = e.message
                        }
                    }
                },
                enabled = Validation.postContentError(newPost) == null,
            ) { Text("Post") }
        }
        error?.let { Text(it, color = MaterialTheme.colorScheme.error) }
        Spacer(Modifier.height(12.dp))
        LazyColumn {
            items(posts) { post ->
                Card(Modifier.fillMaxWidth().padding(vertical = 4.dp)) {
                    Column(Modifier.padding(12.dp)) {
                        Text(post.content)
                        Text(post.created_at, style = MaterialTheme.typography.bodySmall)
                    }
                }
            }
        }
    }
}
