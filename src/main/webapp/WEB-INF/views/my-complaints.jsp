<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="jakarta.tags.core" prefix="c" %>
<%@ taglib uri="jakarta.tags.functions" prefix="fn" %>
<c:set var="pageTitle" value="My Complaints"/>
<c:set var="pageSubtitle" value="${villageName} Dashboard"/>
<c:set var="localityDisplay" value="${villageName}"/>
<c:set var="activeNav" value="my-complaints"/>
<%@ include file="fragments/user-shell-top.jspf" %>

<div class="page-header-bar">
    <div>
        <h1 class="page-header-title"><i class="bi bi-list-check text-primary"></i> My Complaints</h1>
        <p class="page-header-sub">Track complaints submitted from <c:out value="${villageName}"/>.</p>
    </div>
    <div class="page-header-actions">
        <a href="${pageContext.request.contextPath}/complaint" class="btn btn-primary btn-sm">
            <i class="bi bi-plus-circle"></i> New Complaint
        </a>
    </div>
</div>

<section class="ui-window">
    <div class="ui-window-header">
        <div class="ui-window-title">
            <span class="ui-window-icon"><i class="bi bi-table"></i></span>
            <span>Submission History</span>
            <span class="status-pill pill-neutral">${fn:length(complaints)} total</span>
        </div>
        <c:if test="${not empty complaints}">
            <div class="table-search-wrap">
                <i class="bi bi-search" aria-hidden="true"></i>
                <input type="search" id="tableFilter" class="table-search-input" placeholder="Search complaints..." aria-label="Search complaints"/>
            </div>
        </c:if>
    </div>

    <div class="ui-window-body p-0">
        <c:choose>
            <c:when test="${empty complaints}">
                <div class="empty-state">
                    <span class="empty-state-icon"><i class="bi bi-inbox"></i></span>
                    <div class="empty-state-title">No complaints found</div>
                    <div class="empty-state-text">You have not submitted any complaints yet.</div>
                    <a href="${pageContext.request.contextPath}/complaint" class="btn btn-primary btn-sm">
                        <i class="bi bi-plus-circle"></i> Submit First Complaint
                    </a>
                </div>
            </c:when>
            <c:otherwise>
                <div tabindex="0" role="region" aria-label="My complaints table" class="table-wrapper">
                    <table class="data-table" id="myComplaintsTable">
                        <thead>
                            <tr>
                                <th>ID</th>
                                <th>Type</th>
                                <th>Description</th>
                                <th>Submitted Date</th>
                                <th>Action</th>
                            </tr>
                        </thead>
                        <tbody>
                            <c:forEach var="complaint" items="${complaints}">
                                <tr>
                                    <td><span class="status-pill pill-neutral">#${complaint.id}</span></td>
                                    <td><span class="status-pill pill-primary fmt-enum"><c:out value="${complaint.type}"/></span></td>
                                    <td>
                                        <c:choose>
                                            <c:when test="${fn:length(complaint.content) > 100}">
                                                <c:out value="${fn:substring(complaint.content, 0, 100)}"/>...
                                            </c:when>
                                            <c:otherwise>
                                                <c:out value="${complaint.content}"/>
                                            </c:otherwise>
                                        </c:choose>
                                    </td>
                                    <td class="text-muted small fmt-date"><c:out value="${complaint.createdAt}"/></td>
                                    <td>
                                        <a href="${pageContext.request.contextPath}/complaints/${complaint.id}" class="btn btn-sm btn-secondary">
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
    const filterInput = document.getElementById('tableFilter');
    if (filterInput) {
        filterInput.addEventListener('input', function () {
            const q = this.value.toLowerCase();
            document.querySelectorAll('#myComplaintsTable tbody tr').forEach(function (row) {
                row.style.display = row.textContent.toLowerCase().includes(q) ? '' : 'none';
            });
        });
    }
</script>

<%@ include file="fragments/shell-bottom.jspf" %>
