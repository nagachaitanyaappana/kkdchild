<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="jakarta.tags.core" prefix="c" %>
<c:set var="pageTitle" value="Admin Dashboard"/>
<c:set var="pageSubtitle" value="District Monitoring Overview"/>
<c:set var="activeNav" value="dashboard"/>
<%@ include file="fragments/admin-shell-top.jspf" %>

<section class="hero-banner-box">
    <div>
        <h1>Welcome, Admin</h1>
        <p>Government Child Welfare Monitoring System — monitor complaints, locality reports, and district activity from one workspace.</p>
    </div>
    <div class="d-flex flex-wrap gap-2">
        <a href="${pageContext.request.contextPath}/admin/reports" class="btn btn-primary">
            <i class="bi bi-bar-chart-line"></i> Open Reports
        </a>
        <a href="${pageContext.request.contextPath}/admin/complaints" class="btn btn-outline-light">
            <i class="bi bi-file-earmark-text"></i> View Complaints
        </a>
    </div>
</section>

<div class="bento-grid-3">
    <a href="${pageContext.request.contextPath}/admin/reports" class="text-decoration-none">
        <article class="portal-window">
            <div class="portal-window-body">
                <div class="portal-icon-badge emerald">
                    <i class="bi bi-bar-chart-line" aria-hidden="true"></i>
                </div>
                <h2 class="portal-title">View Reports</h2>
                <p class="portal-desc">Inspect district analytics, monthly trends, complaint breakdowns, and export Excel or PDF reports.</p>
            </div>
            <div class="portal-window-footer">
                <span>Open Analytics</span>
                <i class="bi bi-arrow-right" aria-hidden="true"></i>
            </div>
        </article>
    </a>

    <a href="${pageContext.request.contextPath}/admin/complaints" class="text-decoration-none">
        <article class="portal-window">
            <div class="portal-window-body">
                <div class="portal-icon-badge rose">
                    <i class="bi bi-file-earmark-text" aria-hidden="true"></i>
                </div>
                <h2 class="portal-title">View Complaints</h2>
                <p class="portal-desc">Review submitted child welfare cases, inspect full descriptions, and verify uploaded photo evidence.</p>
            </div>
            <div class="portal-window-footer">
                <span>Browse Case Log</span>
                <i class="bi bi-arrow-right" aria-hidden="true"></i>
            </div>
        </article>
    </a>

    <a href="${pageContext.request.contextPath}/admin/localities" class="text-decoration-none">
        <article class="portal-window">
            <div class="portal-window-body">
                <div class="portal-icon-badge amber">
                    <i class="bi bi-geo-alt" aria-hidden="true"></i>
                </div>
                <h2 class="portal-title">View Localities</h2>
                <p class="portal-desc">Navigate mandals, municipalities, corporations, and nagar panchayats to check locality reporting status.</p>
            </div>
            <div class="portal-window-footer">
                <span>Explore Divisions</span>
                <i class="bi bi-arrow-right" aria-hidden="true"></i>
            </div>
        </article>
    </a>
</div>

<section class="ui-window">
    <div class="ui-window-header">
        <div class="ui-window-title">
            <span class="ui-window-icon slate"><i class="bi bi-compass"></i></span>
            <span>Quick Navigation Guide</span>
        </div>
        <span class="status-pill pill-primary">District Workspace</span>
    </div>
    <div class="ui-window-body">
        <div class="meta-grid">
            <div class="meta-tile">
                <div class="meta-tile-label">Analytics &amp; Exports</div>
                <div class="meta-tile-value">Charts, Top 5 Divisions &amp; Excel/PDF Downloads</div>
            </div>
            <div class="meta-tile">
                <div class="meta-tile-label">Case Inspection</div>
                <div class="meta-tile-value">Full Complaint Records &amp; Zoomable Evidence Gallery</div>
            </div>
            <div class="meta-tile">
                <div class="meta-tile-label">Administrative Coverage</div>
                <div class="meta-tile-value">Mandals, Municipalities, Corporations &amp; Wards</div>
            </div>
        </div>
    </div>
</section>

<%@ include file="fragments/shell-bottom.jspf" %>
