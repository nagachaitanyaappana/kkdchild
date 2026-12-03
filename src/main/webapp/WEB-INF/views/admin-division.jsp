<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="jakarta.tags.core" prefix="c" %>
<%@ taglib uri="jakarta.tags.fmt" prefix="fmt" %>
<c:set var="pageTitle" value="${division.name}"/>
<c:set var="pageSubtitle" value="Division Directory"/>
<c:set var="activeNav" value="localities"/>
<%@ include file="fragments/admin-shell-top.jspf" %>

<nav aria-label="breadcrumb" class="breadcrumb-bar">
    <ol class="breadcrumb">
        <li class="breadcrumb-item"><a href="${pageContext.request.contextPath}/admin/dashboard"><i class="bi bi-grid-1x2"></i> Dashboard</a></li>
        <li class="breadcrumb-item"><a href="${pageContext.request.contextPath}/admin/localities"><i class="bi bi-geo-alt"></i> Localities</a></li>
        <li class="breadcrumb-item active" aria-current="page"><c:out value="${division.name}"/></li>
    </ol>
</nav>

<div class="page-header-bar">
    <div>
        <h1 class="page-header-title">
            <c:out value="${division.name}"/>
            <span class="status-pill pill-neutral ms-1 fmt-enum">${division.type}</span>
        </h1>
        <p class="page-header-sub">Administrative division locality status and complaint counts.</p>
    </div>
    <div class="page-header-actions">
        <a href="${pageContext.request.contextPath}/admin/division/${division.id}/export/excel" class="btn btn-success btn-sm">
            <i class="bi bi-file-earmark-excel"></i> Export Excel
        </a>
        <a href="${pageContext.request.contextPath}/admin/division/${division.id}/export/pdf" class="btn btn-danger btn-sm">
            <i class="bi bi-file-earmark-pdf"></i> Export PDF
        </a>
        <a href="${pageContext.request.contextPath}/admin/localities" class="btn btn-secondary btn-sm">
            <i class="bi bi-arrow-left"></i> Back
        </a>
    </div>
</div>

<section class="ui-window">
    <div class="ui-window-header">
        <div class="ui-window-title">
            <span class="ui-window-icon"><i class="bi bi-houses"></i></span>
            <span>
                <c:choose>
                    <c:when test="${division.type == 'MANDAL'}">Villages</c:when>
                    <c:when test="${division.type == 'MUNICIPALITY' || division.type == 'CORPORATION' || division.type == 'NAGAR_PANCHAYAT'}">Wards</c:when>
                    <c:otherwise>Localities</c:otherwise>
                </c:choose>
            </span>
        </div>
        <span class="status-pill pill-primary">${localities.size()} registered</span>
    </div>

    <div class="ui-window-body cards-surface">
        <c:choose>
            <c:when test="${empty localities}">
                <div class="empty-state">
                    <span class="empty-state-icon"><i class="bi bi-geo-alt"></i></span>
                    <div class="empty-state-title">No localities found</div>
                    <div class="empty-state-text">This division does not have any localities registered yet.</div>
                </div>
            </c:when>
            <c:otherwise>
                <div class="cards-grid">
                    <c:forEach var="locality" items="${localities}">
                        <c:set var="status" value="${statusMap[locality.id]}"/>
                        <c:set var="locComplaints" value="${complaintCountMap[locality.id]}"/>
                        <c:set var="lastReport" value="${lastReportMap[locality.id]}"/>
                        <a href="${pageContext.request.contextPath}/admin/village/${locality.id}" class="text-decoration-none">
                            <div class="locality-box">
                                <div class="locality-box-head">
                                    <div class="locality-box-title"><c:out value="${locality.name}"/></div>
                                    <c:choose>
                                        <c:when test="${status == 'Active'}">
                                            <span class="locality-badge locality-active">Active</span>
                                        </c:when>
                                        <c:when test="${status == 'Pending'}">
                                            <span class="locality-badge locality-pending">Pending</span>
                                        </c:when>
                                        <c:otherwise>
                                            <span class="locality-badge locality-no-reports">No Reports</span>
                                        </c:otherwise>
                                    </c:choose>
                                </div>
                                <div class="locality-box-meta">
                                    <span>
                                        <c:choose>
                                            <c:when test="${division.type == 'MANDAL'}">Village</c:when>
                                            <c:when test="${division.type == 'MUNICIPALITY' || division.type == 'CORPORATION' || division.type == 'NAGAR_PANCHAYAT'}">Ward</c:when>
                                            <c:otherwise>Locality</c:otherwise>
                                        </c:choose>
                                        &middot; <strong><c:out value="${locComplaints}"/></strong> ${locComplaints == 1 ? 'Complaint' : 'Complaints'}
                                    </span>
                                    <span>Last report: <c:out value="${lastReport}"/></span>
                                </div>
                                <div class="locality-box-footer">
                                    <span>View Complaints</span>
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
