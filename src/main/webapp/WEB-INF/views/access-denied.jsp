<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <title>Access Denied - Child Welfare Monitoring System</title>
    <meta charset="UTF-8"/>
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <link href="${pageContext.request.contextPath}/resources/css/bootstrap.min.css" rel="stylesheet"/>
    <link href="${pageContext.request.contextPath}/resources/css/bootstrap-icons.css" rel="stylesheet"/>
    <link rel="stylesheet" type="text/css" href="${pageContext.request.contextPath}/resources/css/global.css">
</head>
<body>
<main class="workspace" style="min-block-size:100dvh; display:grid; place-items:center;">
    <div class="ui-window" style="max-inline-size:520px; inline-size:100%;">
        <div class="ui-window-header">
            <div class="ui-window-title">
                <span class="ui-window-icon rose"><i class="bi bi-shield-lock"></i></span>
                <span>Access Restricted</span>
            </div>
            <span class="status-pill pill-danger">403 Forbidden</span>
        </div>
        <div class="ui-window-body text-center" style="padding:2.25rem 1.75rem;">
            <i class="bi bi-exclamation-triangle-fill error-code" aria-hidden="true"></i>
            <h1 class="error-title">Access Denied</h1>
            <p class="error-message">You do not have permission to view this resource. Please contact your administrator if you believe this is an error.</p>
            <div class="error-actions">
                <a href="${pageContext.request.contextPath}/admin/dashboard" class="btn btn-primary">
                    <i class="bi bi-speedometer2"></i> Go to Dashboard
                </a>
                <button type="button" onclick="history.back()" class="btn btn-secondary">
                    <i class="bi bi-arrow-left"></i> Go Back
                </button>
                <a href="${pageContext.request.contextPath}/login" class="btn btn-secondary">
                    <i class="bi bi-box-arrow-right"></i> Sign In
                </a>
            </div>
        </div>
    </div>
</main>
</body>
</html>
