<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="jakarta.tags.core" prefix="c" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <title>Reset Password - Child Protection System</title>
    <meta charset="UTF-8"/>
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <link href="${pageContext.request.contextPath}/resources/css/bootstrap-icons.css" rel="stylesheet"/>
    <link rel="stylesheet" type="text/css" href="${pageContext.request.contextPath}/resources/css/main.css">
</head>
<body>
<main class="auth-viewport">
    <section class="auth-window auth-window-single" aria-label="Reset password">
        <div class="auth-form-pane">
            <div class="auth-form-header">
                <h1 class="auth-form-title">Reset Password</h1>
                <p class="auth-form-sub">Enter your reset token and choose a new password.</p>
            </div>

            <c:if test="${param.resetSuccess != null}">
                <div class="login-success-box show" role="status">
                    <i class="bi bi-check-circle-fill" aria-hidden="true"></i>
                    <span>Your password has been reset. Please log in.</span>
                </div>
            </c:if>
            <c:if test="${error != null}">
                <div class="login-error-box show" role="alert">
                    <i class="bi bi-exclamation-triangle-fill" aria-hidden="true"></i>
                    <span>${error}</span>
                </div>
            </c:if>

            <form action="${pageContext.request.contextPath}/reset-password" method="post">
                <input type="hidden" name="${_csrf.parameterName}" value="${_csrf.token}"/>
                <div class="auth-field">
                    <label for="token">Reset Token</label>
                    <input type="text" class="auth-input" id="token" name="token" value="${token}" required/>
                </div>
                <div class="auth-field">
                    <label for="newPassword">New Password</label>
                    <input type="password" class="auth-input" id="newPassword" name="newPassword" required/>
                </div>
                <div class="auth-field">
                    <label for="confirmPassword">Confirm New Password</label>
                    <input type="password" class="auth-input" id="confirmPassword" name="confirmPassword" required/>
                </div>
                <button type="submit" class="auth-submit-btn">
                    <i class="bi bi-check2-circle" aria-hidden="true"></i>
                    <span>Reset</span>
                </button>
            </form>

            <div class="auth-footer-note">
                <a href="${pageContext.request.contextPath}/login" class="auth-link">&larr; Back to Login</a>
            </div>
        </div>
    </section>
</main>
</body>
</html>
