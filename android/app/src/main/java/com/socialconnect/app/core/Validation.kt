package com.socialconnect.app.core

/** Shared validation rules. Keep in sync with iOS Validation.swift and CONTRIBUTING.md. */
object Validation {
    private val usernameRegex = Regex("^[a-z][a-z0-9_]*$")

    fun usernameError(username: String): String? {
        val t = username.trim()
        return when {
            t.length !in 3..30 -> "Username must be 3–30 characters."
            !usernameRegex.matches(t) -> "Username must start with a letter and use lowercase letters, digits, or _."
            else -> null
        }
    }

    fun displayNameError(name: String): String? {
        val t = name.trim()
        return if (t.isEmpty() || t.length > 50) "Display name must be 1–50 characters." else null
    }

    fun bioError(bio: String): String? =
        if (bio.length > 160) "Bio must be 160 characters or fewer." else null

    fun postContentError(content: String): String? {
        val t = content.trim()
        return if (t.length !in 1..500) "Post must be 1–500 characters." else null
    }

    fun commentError(body: String): String? {
        val t = body.trim()
        return if (t.length !in 1..280) "Comment must be 1–280 characters." else null
    }
}
