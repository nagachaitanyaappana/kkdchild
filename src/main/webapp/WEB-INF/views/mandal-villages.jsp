<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="jakarta.tags.core" prefix="c" %>
<%@ taglib uri="jakarta.tags.fmt" prefix="fmt" %>
<c:set var="pageTitle" value="Villages - ${mandal.name}"/>
<c:set var="pageSubtitle" value="Village Directory"/>
<c:set var="activeNav" value="localities"/>
<%@ include file="fragments/admin-shell-top.jspf" %>

<div class="page-header-bar">
    <div>
        <h1 class="page-header-title"><i class="bi bi-houses text-primary"></i> Villages in <c:out value="${mandal.name}"/></h1>
        <p class="page-header-sub"><i class="bi bi-geo-alt"></i> District: <c:out value="${mandal.district}"/></p>
    </div>
    <div class="page-header-actions">
        <a href="${pageContext.request.contextPath}/admin/mandal/${mandal.id}/reports" class="btn btn-primary btn-sm">
            <i class="bi bi-bar-chart"></i> Mandal Reports
        </a>
        <a href="${pageContext.request.contextPath}/admin/dashboard" class="btn btn-secondary btn-sm">
            <i class="bi bi-arrow-left"></i> Back to Mandals
        </a>
    </div>
</div>

<section class="ui-window mb-4">
    <div class="ui-window-header">
        <div class="ui-window-title">
            <span class="ui-window-icon"><i class="bi bi-check-circle-fill"></i></span>
            <span>Submitted Villages</span>
        </div>
        <span class="status-pill pill-success">${submitted.size()} village(s)</span>
    </div>
    <div class="ui-window-body cards-surface">
        <c:choose>
            <c:when test="${empty submitted}">
                <div class="page-alert page-alert-error show mb-0">
                    <i class="bi bi-exclamation-triangle-fill"></i>
                    <span>No villages have submitted yet.</span>
                </div>
            </c:when>
            <c:otherwise>
                <div class="cards-grid">
                    <c:forEach var="village" items="${submitted}" varStatus="loop">
                        <c:set var="lastSubmission" value="${lastSubmissionMap[village.id]}"/>
                        <a href="${pageContext.request.contextPath}/admin/village/${village.id}" class="text-decoration-none">
                            <div class="locality-box">
                                <div class="locality-box-head">
                                    <div class="locality-box-title">${loop.index + 1}. <c:out value="${village.name}"/></div>
                                    <c:if test="${not empty lastSubmission}">
                                        <c:set var="daysDiff" value="${daysSinceMap[village.id]}"/>
                                        <c:choose>
                                            <c:when test="${daysDiff <= 14}">
                                                <span class="locality-badge locality-active">Active</span>
                                            </c:when>
                                            <c:otherwise>
                                                <span class="locality-badge locality-pending">Pending</span>
                                            </c:otherwise>
                                        </c:choose>
                                    </c:if>
                                </div>
                                <div class="locality-box-meta">
                                    <span><i class="bi bi-geo-alt me-1"></i> <c:out value="${village.district}"/></span>
                                </div>
                                <div class="locality-box-footer">
                                    <span>View Report</span>
                                    <i class="bi bi-arrow-right"></i>
                                </div>
                            </div>
                        </a>
                    </c:forEach>
                </div>
            </c:otherwise>
        </c:choose>
    </div>
</section>

<section class="ui-window">
    <div class="ui-window-header">
        <div class="ui-window-title">
            <span class="ui-window-icon rose"><i class="bi bi-exclamation-circle-fill"></i></span>
            <span>Not Submitted Villages</span>
        </div>
        <span class="status-pill pill-danger">${notSubmitted.size()} village(s)</span>
    </div>
    <div class="ui-window-body cards-surface">
        <c:choose>
            <c:when test="${empty notSubmitted}">
                <div class="page-alert page-alert-success show mb-0">
                    <i class="bi bi-check-circle-fill"></i>
                    <span>All villages have submitted.</span>
                </div>
            </c:when>
            <c:otherwise>
                <div class="cards-grid">
                    <c:forEach var="village" items="${notSubmitted}" varStatus="loop">
                        <a href="${pageContext.request.contextPath}/admin/village/${village.id}" class="text-decoration-none">
                            <div class="locality-box">
                                <div class="locality-box-head">
                                    <div class="locality-box-title">${loop.index + 1}. <c:out value="${village.name}"/></div>
                                    <span class="locality-badge locality-no-reports">No Reports</span>
                                </div>
                                <div class="locality-box-meta">
                                    <span><i class="bi bi-geo-alt me-1"></i> <c:out value="${village.district}"/></span>
                                </div>
                                <div class="locality-box-footer">
                                    <span>View Details</span>
                                    <i class="bi bi-arrow-right"></i>
                                </div>
                            </div>
                        </a>
                    </c:forEach>
                </div>
            </c:otherwise>
        </c:choose>
    </div>
</section>

<%@ include file="fragments/shell-bottom.jspf" %>
