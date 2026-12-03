<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="jakarta.tags.core" prefix="c" %>
<c:set var="pageTitle" value="Administrative Divisions"/>
<c:set var="pageSubtitle" value="Browse Localities & Divisions"/>
<c:set var="activeNav" value="localities"/>
<%@ include file="fragments/admin-shell-top.jspf" %>

<c:choose>
    <c:when test="${empty selectedType}">
        <div class="page-header-bar">
            <div>
                <h1 class="page-header-title"><i class="bi bi-geo-alt text-primary"></i> Administrative Divisions</h1>
                <p class="page-header-sub">Select a division category to inspect its localities and complaint counts.</p>
            </div>
        </div>

        <div class="kpi-grid">
            <a href="${pageContext.request.contextPath}/admin/localities?type=MANDAL" class="kpi-box interactive text-decoration-none">
                <div class="kpi-top">
                    <div>
                        <div class="kpi-label">Mandals</div>
                        <div class="kpi-value">${mandalCount}</div>
                    </div>
                    <div class="kpi-icon"><i class="bi bi-map"></i></div>
                </div>
                <div class="kpi-footer">
                    <span>View Mandals</span>
                    <i class="bi bi-arrow-right"></i>
                </div>
            </a>

            <a href="${pageContext.request.contextPath}/admin/localities?type=MUNICIPALITY" class="kpi-box tone-amber interactive text-decoration-none">
                <div class="kpi-top">
                    <div>
                        <div class="kpi-label">Municipalities</div>
                        <div class="kpi-value">${municipalityCount}</div>
                    </div>
                    <div class="kpi-icon"><i class="bi bi-building"></i></div>
                </div>
                <div class="kpi-footer">
                    <span>View Municipalities</span>
                    <i class="bi bi-arrow-right"></i>
                </div>
            </a>

            <a href="${pageContext.request.contextPath}/admin/localities?type=CORPORATION" class="kpi-box tone-rose interactive text-decoration-none">
                <div class="kpi-top">
                    <div>
                        <div class="kpi-label">Municipal Corporation</div>
                        <div class="kpi-value">${corporationCount}</div>
                    </div>
                    <div class="kpi-icon"><i class="bi bi-building-fill"></i></div>
                </div>
                <div class="kpi-footer">
                    <span>View Corporation</span>
                    <i class="bi bi-arrow-right"></i>
                </div>
            </a>

            <a href="${pageContext.request.contextPath}/admin/localities?type=NAGAR_PANCHAYAT" class="kpi-box tone-slate interactive text-decoration-none">
                <div class="kpi-top">
                    <div>
                        <div class="kpi-label">Nagar Panchayats</div>
                        <div class="kpi-value">${nagarPanchayatCount}</div>
                    </div>
                    <div class="kpi-icon"><i class="bi bi-house-fill"></i></div>
                </div>
                <div class="kpi-footer" style="color:var(--text);">
                    <span>View Nagar Panchayats</span>
                    <i class="bi bi-arrow-right"></i>
                </div>
            </a>
        </div>
    </c:when>

    <c:otherwise>
        <c:set var="typeLabel" value="${selectedType}"/>
        <c:choose>
            <c:when test="${selectedType == 'MANDAL'}"><c:set var="typeLabel" value="Mandals"/></c:when>
            <c:when test="${selectedType == 'MUNICIPALITY'}"><c:set var="typeLabel" value="Municipalities"/></c:when>
            <c:when test="${selectedType == 'CORPORATION'}"><c:set var="typeLabel" value="Municipal Corporation"/></c:when>
            <c:when test="${selectedType == 'NAGAR_PANCHAYAT'}"><c:set var="typeLabel" value="Nagar Panchayats"/></c:when>
        </c:choose>

        <div class="page-header-bar">
            <div>
                <h1 class="page-header-title"><i class="bi bi-geo-alt text-primary"></i> <c:out value="${typeLabel}"/></h1>
                <p class="page-header-sub">Select a division to view its villages, wards, and reports.</p>
            </div>
            <div class="page-header-actions">
                <a href="${pageContext.request.contextPath}/admin/localities" class="btn btn-secondary btn-sm">
                    <i class="bi bi-arrow-left"></i> All Categories
                </a>
            </div>
        </div>

        <c:set var="divisions" value="${filteredDivisions}"/>
        <section class="ui-window">
            <div class="ui-window-header">
                <div class="ui-window-title">
                    <span class="ui-window-icon"><i class="bi bi-diagram-3"></i></span>
                    <span><c:out value="${typeLabel}"/> Directory</span>
                </div>
                <span class="status-pill pill-neutral">${divisions.size()} division(s)</span>
            </div>
            <div class="ui-window-body cards-surface">
                <c:choose>
                    <c:when test="${empty divisions}">
                        <div class="empty-state">
                            <span class="empty-state-icon"><i class="bi bi-search"></i></span>
                            <div class="empty-state-title">No divisions found</div>
                            <div class="empty-state-text">No divisions match this category.</div>
                        </div>
                    </c:when>
                    <c:otherwise>
                        <div class="cards-grid">
                            <c:forEach var="division" items="${divisions}">
                                <a href="${pageContext.request.contextPath}/admin/division/${division.id}" class="text-decoration-none">
                                    <div class="locality-box">
                                        <div class="locality-box-head">
                                            <div class="locality-box-title"><c:out value="${division.name}"/></div>
                                            <span class="status-pill pill-primary">${division.localities.size()} units</span>
                                        </div>
                                        <div class="locality-box-meta">
                                            <span><i class="bi bi-file-earmark-text me-1"></i> <c:out value="${divisionStats[division.id]}"/> Complaints</span>
                                        </div>
                                        <div class="locality-box-footer">
                                            <span>Open Division</span>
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
    </c:otherwise>
</c:choose>

<%@ include file="fragments/shell-bottom.jspf" %>
