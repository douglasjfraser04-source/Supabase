package com.socialconnect.app.auth

import androidx.lifecycle.ViewModel
import androidx.lifecycle.viewModelScope
import com.socialconnect.app.core.Supabase
import com.socialconnect.app.core.Validation
import io.github.jan.supabase.auth.auth
import io.github.jan.supabase.auth.providers.builtin.Email
import kotlinx.coroutines.flow.MutableStateFlow
import kotlinx.coroutines.flow.StateFlow
import kotlinx.coroutines.launch
import kotlinx.serialization.json.buildJsonObject
import kotlinx.serialization.json.put

data class AuthUiState(
    val isSignedIn: Boolean = false,
    val isLoading: Boolean = false,
    val error: String? = null,
)

class AuthViewModel : ViewModel() {
    private val _state = MutableStateFlow(AuthUiState())
    val state: StateFlow<AuthUiState> = _state

    init {
        viewModelScope.launch {
            _state.value = _state.value.copy(isSignedIn = Supabase.client.auth.currentSessionOrNull() != null)
        }
    }

    fun signUp(email: String, password: String, username: String, displayName: String) {
        Validation.usernameError(username)?.let { setError(it); return }
        Validation.displayNameError(displayName)?.let { setError(it); return }
        viewModelScope.launch {
            _state.value = _state.value.copy(isLoading = true, error = null)
            try {
                Supabase.client.auth.signUpWith(Email) {
                    this.email = email.trim()
                    this.password = password
                    data = buildJsonObject {
                        put("username", username.trim())
                        put("display_name", displayName.trim())
                    }
                }
                _state.value = _state.value.copy(
                    isLoading = false,
                    error = "Check your email to confirm your account, then log in.",
                )
            } catch (e: Exception) {
                _state.value = _state.value.copy(isLoading = false, error = e.message)
            }
        }
    }

    fun signIn(email: String, password: String) {
        viewModelScope.launch {
            _state.value = _state.value.copy(isLoading = true, error = null)
            try {
                Supabase.client.auth.signInWith(Email) {
                    this.email = email.trim()
                    this.password = password
                }
                _state.value = _state.value.copy(isLoading = false, isSignedIn = true)
            } catch (e: Exception) {
                _state.value = _state.value.copy(isLoading = false, error = e.message)
            }
        }
    }

    fun signOut() {
        viewModelScope.launch {
            try {
                Supabase.client.auth.signOut()
                _state.value = AuthUiState()
            } catch (e: Exception) {
                setError(e.message)
            }
        }
    }

    private fun setError(msg: String?) {
        _state.value = _state.value.copy(error = msg)
    }
}
