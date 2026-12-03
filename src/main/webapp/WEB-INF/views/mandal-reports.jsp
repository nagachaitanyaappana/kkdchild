<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="jakarta.tags.core" prefix="c" %>
<c:set var="pageTitle" value="Reports - ${mandal.name}"/>
<c:set var="pageSubtitle" value="${mandal.district}"/>
<c:set var="activeNav" value="reports"/>
<%@ include file="fragments/admin-shell-top.jspf" %>

<div class="page-header-bar">
    <div>
        <h1 class="page-header-title">
            <i class="bi bi-bar-chart text-primary"></i> Mandal Reports
            <span class="status-pill pill-primary ms-1">Total Villages: ${totalVillages}</span>
        </h1>
        <p class="page-header-sub"><i class="bi bi-geo-alt"></i> <c:out value="${mandal.name}"/> &middot; <c:out value="${mandal.district}"/></p>
    </div>
    <div class="page-header-actions">
        <a href="${pageContext.request.contextPath}/admin/mandal/${mandal.id}" class="btn btn-secondary btn-sm">
            <i class="bi bi-arrow-left"></i> Back to Villages
        </a>
    </div>
</div>

<div class="kpi-grid">
    <div class="kpi-box">
        <div class="kpi-top">
            <div>
                <div class="kpi-label">Total Complaints</div>
                <div class="kpi-value">${totalComplaints}</div>
            </div>
            <div class="kpi-icon"><i class="bi bi-file-earmark-text"></i></div>
        </div>
    </div>
    <div class="kpi-box tone-rose">
        <div class="kpi-top">
            <div>
                <div class="kpi-label">Pending Complaints</div>
                <div class="kpi-value">${pendingComplaints}</div>
            </div>
            <div class="kpi-icon"><i class="bi bi-exclamation-circle"></i></div>
        </div>
    </div>
</div>

<div class="bento-grid-2">
    <section id="submittedTable" class="ui-window">
        <div class="ui-window-header">
            <div class="ui-window-title">
                <span class="ui-window-icon"><i class="bi bi-check-circle-fill"></i></span>
                <span>Submitted Villages</span>
            </div>
            <span class="status-pill pill-success">${submitted.size()} submitted</span>
        </div>
        <div class="ui-window-body p-0">
            <div tabindex="0" role="region" aria-label="Submitted villages table" class="table-wrapper">
                <table class="data-table">
                    <thead>
                        <tr>
                            <th>#</th>
                            <th>Village Name</th>
                            <th>Last Submission</th>
                        </tr>
                    </thead>
                    <tbody>
                        <c:forEach var="village" items="${submitted}" varStatus="loop">
                            <tr>
                                <td>${loop.index + 1}</td>
                                <td class="fw-semibold"><c:out value="${village.name}"/></td>
                                <td class="text-muted small">
                                    <c:set var="complaints" value="${complainMap[village.id]}"/>
                                    <c:choose>
                                        <c:when test="${not empty complaints}">
                                            <c:out value="${complaints[0].createdAt}"/>
                                        </c:when>
                                        <c:otherwise>N/A</c:otherwise>
                                    </c:choose>
                                </td>
                            </tr>
                        </c:forEach>
                        <c:if test="${empty submitted}">
                            <tr>
                                <td colspan="3" class="text-center text-muted py-4">No villages have submitted yet.</td>
                            </tr>
                        </c:if>
                    </tbody>
                </table>
            </div>
        </div>
    </section>

    <section id="pendingTable" class="ui-window">
        <div class="ui-window-header">
            <div class="ui-window-title">
                <span class="ui-window-icon rose"><i class="bi bi-exclamation-circle-fill"></i></span>
                <span>Pending Villages</span>
            </div>
            <span class="status-pill pill-danger">${notSubmitted.size()} pending</span>
        </div>
        <div class="ui-window-body p-0">
            <div tabindex="0" role="region" aria-label="Pending villages table" class="table-wrapper">
                <table class="data-table">
                    <thead>
                        <tr>
                            <th>#</th>
                            <th>Village Name</th>
                            <th>Status</th>
                        </tr>
                    </thead>
                    <tbody>
                        <c:forEach var="village" items="${notSubmitted}" varStatus="loop">
                            <tr>
                                <td>${loop.index + 1}</td>
                                <td class="fw-semibold"><c:out value="${village.name}"/></td>
                                <td><span class="locality-badge locality-no-reports">No Reports</span></td>
                            </tr>
                        </c:forEach>
                        <c:if test="${empty notSubmitted}">
                            <tr>
                                <td colspan="3" class="text-center text-muted py-4">All villages have submitted.</td>
                            </tr>
                        </c:if>
                    </tbody>
                </table>
            </div>
        </div>
    </section>
</div>

<%@ include file="fragments/shell-bottom.jspf" %>
