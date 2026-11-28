package com.socialconnect.app

import com.socialconnect.app.core.Validation
import org.junit.Assert.assertNotNull
import org.junit.Assert.assertNull
import org.junit.Test

class ValidationTest {
    @Test fun validUsername() = assertNull(Validation.usernameError("jane_doe1"))
    @Test fun usernameTooShort() = assertNotNull(Validation.usernameError("ab"))
    @Test fun usernameUppercase() = assertNotNull(Validation.usernameError("Jane"))
    @Test fun usernameStartsWithDigit() = assertNotNull(Validation.usernameError("1jane"))
    @Test fun postEmpty() = assertNotNull(Validation.postContentError("   "))
    @Test fun postTooLong() = assertNotNull(Validation.postContentError("a".repeat(501)))
    @Test fun commentValid() = assertNull(Validation.commentError("Hello!"))
}
