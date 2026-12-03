<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="jakarta.tags.core" prefix="c" %>
<%@ taglib uri="jakarta.tags.functions" prefix="fn" %>
<c:set var="pageTitle" value="All Complaints"/>
<c:set var="pageSubtitle" value="District Complaint Registry"/>
<c:set var="activeNav" value="complaints"/>
<%@ include file="fragments/admin-shell-top.jspf" %>

<div class="page-header-bar">
    <div>
        <h1 class="page-header-title"><i class="bi bi-file-earmark-text text-primary"></i> All Complaints</h1>
        <p class="page-header-sub">Inspect submitted complaints across all localities.</p>
    </div>
    <div class="page-header-actions">
        <a href="${pageContext.request.contextPath}/admin/reports" class="btn btn-secondary btn-sm">
            <i class="bi bi-bar-chart-line"></i> View Reports
        </a>
    </div>
</div>

<section class="ui-window">
    <div class="ui-window-header">
        <div class="ui-window-title">
            <span class="ui-window-icon"><i class="bi bi-table"></i></span>
            <span>Complaints Registry</span>
            <span class="status-pill pill-neutral">${fn:length(complaints)} records</span>
        </div>
        <c:if test="${not empty complaints}">
            <div class="table-search-wrap">
                <i class="bi bi-search" aria-hidden="true"></i>
                <input type="search" id="adminComplaintsFilter" class="table-search-input" placeholder="Filter by ID, type, locality..." aria-label="Filter complaints"/>
            </div>
        </c:if>
    </div>

    <div class="ui-window-body p-0">
        <c:choose>
            <c:when test="${empty complaints}">
                <div class="empty-state">
                    <span class="empty-state-icon"><i class="bi bi-inbox"></i></span>
                    <div class="empty-state-title">No matching complaints found</div>
                    <div class="empty-state-text">Try changing your filters or check back later.</div>
                    <a href="${pageContext.request.contextPath}/admin/complaints" class="btn btn-primary btn-sm">
                        <i class="bi bi-arrow-counterclockwise"></i> Clear Filters
                    </a>
                </div>
            </c:when>
            <c:otherwise>
                <div tabindex="0" role="region" aria-label="All complaints table" class="table-wrapper">
                    <table class="data-table" id="adminComplaintsTable">
                        <thead>
                            <tr>
                                <th>ID</th>
                                <th>Type</th>
                                <th>Locality</th>
                                <th>Submitted By</th>
                                <th>Created Date</th>
                                <th>Action</th>
                            </tr>
                        </thead>
                        <tbody>
                            <c:forEach var="complaint" items="${complaints}">
                                <tr>
                                    <td><span class="status-pill pill-neutral">#${complaint.id}</span></td>
                                    <td><span class="status-pill pill-primary fmt-enum"><c:out value="${complaint.type}"/></span></td>
                                    <td class="fw-semibold"><c:out value="${complaint.user.village.name}"/></td>
                                    <td><c:out value="${complaint.user.username}"/></td>
                                    <td class="text-muted small fmt-date"><c:out value="${complaint.createdAt}"/></td>
                                    <td>
                                        <a href="${pageContext.request.contextPath}/admin/complaints/${complaint.id}" class="btn btn-sm btn-secondary">
                                            <i class="bi bi-eye"></i> View Details
                                        </a>
                                    </td>
                                </tr>
                            </c:forEach>
                        </tbody>
                    </table>
                </div>
            </c:otherwise>
        </c:choose>
    </div>
</section>

<script>
    const adminFilter = document.getElementById('adminComplaintsFilter');
    if (adminFilter) {
        adminFilter.addEventListener('input', function () {
            const q = this.value.toLowerCase();
            document.querySelectorAll('#adminComplaintsTable tbody tr').forEach(function (row) {
                row.style.display = row.textContent.toLowerCase().includes(q) ? '' : 'none';
            });
        });
    }
</script>

<%@ include file="fragments/shell-bottom.jspf" %>
