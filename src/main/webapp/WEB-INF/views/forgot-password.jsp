<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="jakarta.tags.core" prefix="c" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <title>Forgot Password - Child Welfare Monitoring System</title>
    <meta charset="UTF-8"/>
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <meta http-equiv="Cache-Control" content="no-cache, no-store, must-revalidate"/>
    <meta http-equiv="Pragma" content="no-cache"/>
    <meta http-equiv="Expires" content="0"/>
    <link href="${pageContext.request.contextPath}/resources/css/bootstrap-icons.css" rel="stylesheet"/>
    <link rel="stylesheet" type="text/css" href="${pageContext.request.contextPath}/resources/css/main.css">
</head>
<body>
<main class="auth-viewport">
    <section class="auth-window auth-window-single" aria-label="Password recovery">
        <div class="auth-form-pane">
            <div class="auth-form-header">
                <h1 class="auth-form-title">Account Recovery</h1>
                <p class="auth-form-sub">Verify your account to reset your password.</p>
            </div>

            <div class="step-pills">
                <div class="step-pill ${step2 == null ? 'active' : ''}">1. Request Code</div>
                <div class="step-pill ${step2 != null ? 'active' : ''}">2. Reset Password</div>
            </div>

            <c:if test="${notFound != null}">
                <div class="login-error-box show" role="alert">
                    <i class="bi bi-exclamation-triangle-fill" aria-hidden="true"></i>
                    <span>No account found with that username or email.</span>
                </div>
            </c:if>

            <c:if test="${otpSent != null}">
                <div class="login-success-box show" role="status">
                    <i class="bi bi-check-circle-fill" aria-hidden="true"></i>
                    <span>A verification code has been sent to <strong>${maskedEmail}</strong>. Please check your email and enter the code below.</span>
                </div>
            </c:if>

            <c:if test="${error != null}">
                <div class="login-error-box show" role="alert">
                    <i class="bi bi-exclamation-triangle-fill" aria-hidden="true"></i>
                    <span>${error}</span>
                </div>
            </c:if>

            <c:if test="${step2 == null}">
                <form action="${pageContext.request.contextPath}/forgot-password" method="post">
                    <input type="hidden" name="_csrf" value="${_csrf.token}"/>
                    <div class="auth-field">
                        <label for="loginIdentifier">Username or Email</label>
                        <input class="auth-input" id="loginIdentifier" type="text" name="loginIdentifier" placeholder="Enter your username or email" required autofocus>
                    </div>
                    <button type="submit" class="auth-submit-btn">
                        <i class="bi bi-envelope-arrow-up" aria-hidden="true"></i>
                        <span>Send Verification Code</span>
                    </button>
                </form>
            </c:if>

            <c:if test="${step2 != null}">
                <form action="${pageContext.request.contextPath}/reset-password" method="post">
                    <input type="hidden" name="_csrf" value="${_csrf.token}"/>
                    <input type="hidden" name="email" value="${email}"/>
                    <div class="auth-field">
                        <label for="otp">Verification Code</label>
                        <input class="auth-input" id="otp" type="text" name="otp" placeholder="Enter verification code" required autofocus>
                    </div>
                    <div class="auth-field">
                        <label for="newPassword">New Password</label>
                        <div class="auth-input-wrap">
                            <input class="auth-input has-toggle" id="newPassword" type="password" name="newPassword" placeholder="Enter new password" required>
                            <button type="button" class="auth-eye-btn toggle-password" data-target="newPassword" aria-label="Toggle new password visibility">
                                <i class="bi bi-eye" aria-hidden="true"></i>
                            </button>
                        </div>
                    </div>
                    <div class="auth-field">
                        <label for="confirmPassword">Confirm New Password</label>
                        <div class="auth-input-wrap">
                            <input class="auth-input has-toggle" id="confirmPassword" type="password" name="confirmPassword" placeholder="Confirm new password" required>
                            <button type="button" class="auth-eye-btn toggle-password" data-target="confirmPassword" aria-label="Toggle confirm password visibility">
                                <i class="bi bi-eye" aria-hidden="true"></i>
                            </button>
                        </div>
                    </div>
                    <button type="submit" class="auth-submit-btn">
                        <i class="bi bi-key" aria-hidden="true"></i>
                        <span>Reset Password</span>
                    </button>
                </form>
            </c:if>

            <div class="auth-footer-note">
                <a href="${pageContext.request.contextPath}/login" class="auth-link">&larr; Back to Login</a>
            </div>
        </div>
    </section>
</main>

<script src="${pageContext.request.contextPath}/resources/js/jquery.min.js"></script>
<script>
    $(document).ready(function(){
        $('.toggle-password').on('click', function() {
            var targetId = $(this).data('target');
            var input = $('#' + targetId);
            var icon = $(this).find('i');
            if (input.attr('type') === 'password') {
                input.attr('type', 'text');
                icon.attr('class', 'bi bi-eye-slash');
            } else {
                input.attr('type', 'password');
                icon.attr('class', 'bi bi-eye');
            }
        });
    });
</script>
</body>
</html>
