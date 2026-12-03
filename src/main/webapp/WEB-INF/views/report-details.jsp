<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="jakarta.tags.core" prefix="c" %>
<%@ taglib uri="jakarta.tags.fmt" prefix="fmt" %>
<c:set var="pageTitle" value="${pageTitle}"/>
<c:set var="pageSubtitle" value="Report Breakdown & Exports"/>
<c:set var="activeNav" value="reports"/>
<%@ include file="fragments/admin-shell-top.jspf" %>

<div class="page-header-bar">
    <div>
        <h1 class="page-header-title"><i class="bi bi-file-earmark-spreadsheet text-primary"></i> <c:out value="${pageTitle}"/></h1>
        <p class="page-header-sub">Detailed tabular report with Excel and PDF download options.</p>
    </div>
    <div class="page-header-actions">
        <a href="${pageContext.request.contextPath}/admin/reports/export/details/excel?type=${reportType}" class="btn btn-success btn-sm">
            <i class="bi bi-file-earmark-excel"></i> Export Excel
        </a>
        <a href="${pageContext.request.contextPath}/admin/reports/export/details/pdf?type=${reportType}" class="btn btn-danger btn-sm">
            <i class="bi bi-file-earmark-pdf"></i> Export PDF
        </a>
        <a href="${pageContext.request.contextPath}/admin/reports" class="btn btn-secondary btn-sm">
            <i class="bi bi-arrow-left"></i> Back
        </a>
    </div>
</div>

<section class="ui-window">
    <div class="ui-window-header">
        <div class="ui-window-title">
            <span class="ui-window-icon"><i class="bi bi-table"></i></span>
            <span>Report Data</span>
        </div>
        <span class="status-pill pill-primary"><c:out value="${reportType}"/></span>
    </div>
    <div class="ui-window-body p-0">
        <c:choose>
            <c:when test="${not empty complaints}">
                <div tabindex="0" role="region" aria-label="Report complaints table" class="table-wrapper">
                    <table class="data-table">
                        <thead>
                            <tr>
                                <th>Complaint ID</th>
                                <th>Complaint Type</th>
                                <th>Locality Name</th>
                                <th>Division / Mandal</th>
                                <th>Submitted By</th>
                                <th>Created Date</th>
                            </tr>
                        </thead>
                        <tbody>
                            <c:forEach var="complaint" items="${complaints}">
                                <tr>
                                    <td><span class="status-pill pill-neutral">#${complaint.id}</span></td>
                                    <td><span class="status-pill pill-primary fmt-enum"><c:out value="${complaint.type}"/></span></td>
                                    <td class="fw-semibold"><c:out value="${complaint.user.village.name}"/></td>
                                    <td>
                                        <c:choose>
                                            <c:when test="${not empty complaint.user.village && not empty villageDivisionMap[complaint.user.village.id] && villageDivisionMap[complaint.user.village.id] != 'N/A'}">
                                                <c:out value="${villageDivisionMap[complaint.user.village.id]}"/>
                                            </c:when>
                                            <c:when test="${complaint.user.village.mandal != null}">
                                                <c:out value="${complaint.user.village.mandal.name}"/>
                                            </c:when>
                                            <c:otherwise>N/A</c:otherwise>
                                        </c:choose>
                                    </td>
                                    <td><c:out value="${complaint.user.username}"/></td>
                                    <td class="text-muted small fmt-date"><c:out value="${complaint.createdAt}"/></td>
                                </tr>
                            </c:forEach>
                        </tbody>
                    </table>
                </div>
            </c:when>

            <c:when test="${not empty pendingVillages}">
                <div tabindex="0" role="region" aria-label="Pending villages table" class="table-wrapper">
                    <table class="data-table">
                        <thead>
                            <tr>
                                <th>Locality Name</th>
                                <th>Division Name</th>
                                <th>Status</th>
                            </tr>
                        </thead>
                        <tbody>
                                <c:forEach var="village" items="${pendingVillages}">
                                <tr>
                                    <td class="fw-semibold"><c:out value="${village.name}"/></td>
                                    <td>
                                        <c:choose>
                                            <c:when test="${not empty villageDivisionMap[village.id] && villageDivisionMap[village.id] != 'N/A'}">
                                                <c:out value="${villageDivisionMap[village.id]}"/>
                                            </c:when>
                                            <c:when test="${village.mandal != null}">
                                                <c:out value="${village.mandal.name}"/>
                                            </c:when>
                                            <c:otherwise>N/A</c:otherwise>
                                        </c:choose>
                                    </td>
                                    <td><span class="locality-badge locality-no-reports">No Reports</span></td>
                                </tr>
                            </c:forEach>
                        </tbody>
                    </table>
                </div>
            </c:when>

            <c:when test="${not empty pendingLocalities}">
                <div tabindex="0" role="region" aria-label="Pending localities table" class="table-wrapper">
                    <table class="data-table">
                        <thead>
                            <tr>
                                <th>Locality Name</th>
                                <th>Division Name</th>
                                <th>Last Report Date</th>
                                <th>Days Since Last Report</th>
                                <th>Status</th>
                            </tr>
                        </thead>
                        <tbody>
                            <c:forEach var="row" items="${pendingLocalities}">
                                <c:set var="village" value="${row.village}"/>
                                <c:set var="status" value="${row.status}"/>
                                <tr>
                                    <td class="fw-semibold"><c:out value="${village.name}"/></td>
                                    <td><c:out value="${row.divisionName != null ? row.divisionName : 'N/A'}"/></td>
                                    <td><c:out value="${row.lastReportDate != null ? row.lastReportDate : 'N/A'}"/></td>
                                    <td><c:out value="${row.daysSince != null ? row.daysSince : 'N/A'}"/></td>
                                    <td>
                                        <c:choose>
                                            <c:when test="${status == 'Active'}">
                                                <span class="locality-badge locality-active">Active</span>
                                            </c:when>
                                            <c:when test="${status == 'Pending'}">
                                                <span class="locality-badge locality-pending">Pending</span>
                                            </c:when>
                                            <c:when test="${status == 'Inactive'}">
                                                <span class="locality-badge locality-pending">Inactive</span>
                                            </c:when>
                                            <c:otherwise>
                                                <span class="locality-badge locality-no-reports">No Reports</span>
                                            </c:otherwise>
                                        </c:choose>
                                    </td>
                                </tr>
                            </c:forEach>
                        </tbody>
                    </table>
                </div>
            </c:when>

            <c:otherwise>
                <div class="empty-state">
                    <span class="empty-state-icon"><i class="bi bi-bar-chart"></i></span>
                    <div class="empty-state-title">No data available</div>
                    <div class="empty-state-text">There is no data available for this report type.</div>
                </div>
            </c:otherwise>
        </c:choose>
    </div>
</section>

<%@ include file="fragments/shell-bottom.jspf" %>
