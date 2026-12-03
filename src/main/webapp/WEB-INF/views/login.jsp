<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="jakarta.tags.core" prefix="c" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <title>Sign In - Child Welfare Monitoring System</title>
    <meta charset="UTF-8"/>
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <link href="${pageContext.request.contextPath}/resources/css/bootstrap-icons.css" rel="stylesheet"/>
    <link rel="stylesheet" type="text/css" href="${pageContext.request.contextPath}/resources/css/main.css">
</head>
<body>

<main class="auth-viewport">
    <section class="auth-window" aria-label="Sign in">
        <div class="auth-brand-pane">
            <div>
                <span class="auth-brand-badge">
                    <i class="bi bi-shield-check" aria-hidden="true"></i>
                    Government of Andhra Pradesh
                </span>
                <h1 class="auth-brand-heading">Child Welfare Monitoring System</h1>
                <p class="auth-brand-copy">
                    Unified district reporting workspace for tracking child protection cases, field evidence, and administrative locality coverage.
                </p>
            </div>

            <ul class="auth-feature-list">
                <li class="auth-feature-item">
                    <i class="bi bi-geo-alt-fill" aria-hidden="true"></i>
                    <span>Mandals, Municipalities, Corporations &amp; Wards</span>
                </li>
                <li class="auth-feature-item">
                    <i class="bi bi-camera-fill" aria-hidden="true"></i>
                    <span>Verified Field Reporting &amp; Photo Evidence</span>
                </li>
                <li class="auth-feature-item">
                    <i class="bi bi-file-earmark-spreadsheet-fill" aria-hidden="true"></i>
                    <span>Live Analytics with Excel &amp; PDF Exports</span>
                </li>
            </ul>
        </div>

        <div class="auth-form-pane">
            <div class="auth-form-header">
                <h2 class="auth-form-title">Welcome back</h2>
                <p class="auth-form-sub">Sign in with your district or locality credentials.</p>
            </div>

            <c:if test="${param.logoutSuccess == 'true'}">
                <div class="login-success-box show" role="status">
                    <i class="bi bi-check-circle-fill" aria-hidden="true"></i>
                    <span>Logged out successfully</span>
                </div>
            </c:if>

            <div id="errorBox" class="login-error-box" role="alert">
                <i class="bi bi-exclamation-triangle-fill" aria-hidden="true"></i>
                <span id="errorText"></span>
            </div>

            <form id="loginForm">
                <div class="auth-field">
                    <label for="username">Username</label>
                    <input class="auth-input" id="username" type="text" placeholder="Enter your username" autocomplete="username" required autofocus>
                </div>

                <div class="auth-field">
                    <label for="password">Password</label>
                    <div class="auth-input-wrap">
                        <input class="auth-input has-toggle" id="password" type="password" placeholder="Enter your password" autocomplete="current-password" required>
                        <button type="button" class="auth-eye-btn" onclick="myFunction()" aria-label="Toggle password visibility">
                            <i id="passEyeIcon" class="bi bi-eye" aria-hidden="true"></i>
                        </button>
                    </div>
                </div>

                <div class="auth-check-row" style="justify-content: flex-end;">
                    <a href="${pageContext.request.contextPath}/forgot-password" class="auth-link">Forgot Password?</a>
                </div>

                <button type="submit" class="auth-submit-btn">
                    <i class="bi bi-box-arrow-in-right" aria-hidden="true"></i>
                    <span>Sign In</span>
                </button>
            </form>

            <div class="auth-footer-note">
                Kakinada District Child Protection Portal &middot; v1.0
            </div>
        </div>
    </section>
</main>

<script>
    function myFunction() {
        var x = document.getElementById("password");
        var cb = document.getElementById("show-pass");
        var icon = document.getElementById("passEyeIcon");
        if (x.type === "password") {
            x.type = "text";
            if (cb) cb.checked = true;
            if (icon) icon.className = "bi bi-eye-slash";
        } else {
            x.type = "password";
            if (cb) cb.checked = false;
            if (icon) icon.className = "bi bi-eye";
        }
    }

    const ctx = "${pageContext.request.contextPath}";
    document.getElementById("loginForm").addEventListener("submit", async function (e) {
        e.preventDefault();
        const errorBox = document.getElementById("errorBox");
        const errorText = document.getElementById("errorText");
        errorBox.classList.remove("show");
        const username = document.getElementById("username").value;
        const password = document.getElementById("password").value;
        try {
            const res = await fetch(ctx + "/api/auth/login", {
                method: "POST",
                headers: { "Content-Type": "application/json" },
                body: JSON.stringify({ username, password })
            });
            if (!res.ok) {
                const text = await res.text();
                let msg = text;
                try {
                    const json = JSON.parse(text);
                    msg = json.error || json.message || text;
                } catch (e) {}
                errorText.textContent = msg || "Invalid username or password";
                errorBox.classList.add("show");
                return;
            }
            const data = await res.json();
            localStorage.setItem("jwt", data.token);
            let landing = ctx + "/complaint";
            try {
                const payload = JSON.parse(atob(data.token.split(".")[1]));
                if (Array.isArray(payload.roles) && payload.roles.includes("ROLE_ADMIN")) {
                    landing = ctx + "/admin/dashboard";
                }
            } catch (e) {}
            window.location.href = landing;
        } catch (err) {
            errorText.textContent = "Login request failed";
            errorBox.classList.add("show");
        }
    });

    (function handleResetToken() {
        const params = new URLSearchParams(window.location.search);
        const token = params.get("token");
        if (!token) return;
        localStorage.setItem("jwt", token);
        let landing = ctx + "/complaint";
        try {
            const payload = JSON.parse(atob(token.split(".")[1]));
            if (Array.isArray(payload.roles) && payload.roles.includes("ROLE_ADMIN")) {
                landing = ctx + "/admin/dashboard";
            }
        } catch (e) {}
        window.location.replace(landing);
    })();

    (function cleanLogoutParam() {
        const params = new URLSearchParams(window.location.search);
        if (params.has("logoutSuccess")) {
            params.delete("logoutSuccess");
            const newUrl = window.location.pathname + (params.toString() ? "?" + params.toString() : "");
            window.history.replaceState({}, "", newUrl);
        }
    })();
</script>
</body>
</html>
