package com.socialconnect.app

import android.os.Bundle
import androidx.activity.ComponentActivity
import androidx.activity.compose.setContent
import androidx.compose.foundation.layout.padding
import androidx.compose.material3.Scaffold
import androidx.compose.material3.Text
import androidx.compose.runtime.Composable
import androidx.compose.runtime.collectAsState
import androidx.compose.runtime.getValue
import androidx.compose.runtime.mutableStateOf
import androidx.compose.runtime.remember
import androidx.compose.runtime.setValue
import androidx.compose.ui.Modifier
import androidx.lifecycle.viewmodel.compose.viewModel
import com.socialconnect.app.auth.AuthScreen
import com.socialconnect.app.auth.AuthViewModel
import com.socialconnect.app.feed.FeedScreen

class MainActivity : ComponentActivity() {
    override fun onCreate(savedInstanceState: Bundle?) {
        super.onCreate(savedInstanceState)
        setContent { App() }
    }
}

@Composable
fun App(viewModel: AuthViewModel = viewModel()) {
    val state by viewModel.state.collectAsState()
    var showFeed by remember { mutableStateOf(state.isSignedIn) }
    Scaffold { padding ->
        if (showFeed || state.isSignedIn) {
            FeedScreen()
        } else {
            AuthScreen(onSignedIn = { showFeed = true })
        }
    }
}
