<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="jakarta.tags.core" prefix="c" %>
<%@ taglib uri="jakarta.tags.fmt" prefix="fmt" %>
<c:set var="pageTitle" value="Village Report - ${village.name}"/>
<c:set var="pageSubtitle" value="Locality Submissions"/>
<c:set var="activeNav" value="localities"/>
<%@ include file="fragments/admin-shell-top.jspf" %>

<div class="page-header-bar">
    <div>
        <h1 class="page-header-title">
            <i class="bi bi-file-earmark-richtext text-primary"></i> <c:out value="${village.name}"/>
            <c:if test="${not empty divisionName && divisionName != 'N/A'}">
                <span class="status-pill pill-neutral ms-1"><c:out value="${divisionName}"/></span>
            </c:if>
            <span class="status-pill pill-primary ms-1">Users: ${userCount}</span>
            <span class="status-pill pill-neutral">Submissions: ${complaints.size()}</span>
        </h1>
        <p class="page-header-sub"><i class="bi bi-geo-alt"></i> District: <c:out value="${districtName}"/></p>
    </div>
    <div class="page-header-actions">
        <c:choose>
            <c:when test="${not empty divisionId}">
                <a href="${pageContext.request.contextPath}/admin/division/${divisionId}" class="btn btn-secondary btn-sm">
                    <i class="bi bi-arrow-left"></i> Back
                </a>
            </c:when>
            <c:when test="${not empty mandalId}">
                <a href="${pageContext.request.contextPath}/admin/mandal/${mandalId}" class="btn btn-secondary btn-sm">
                    <i class="bi bi-arrow-left"></i> Back
                </a>
            </c:when>
            <c:otherwise>
                <a href="${pageContext.request.contextPath}/admin/localities" class="btn btn-secondary btn-sm">
                    <i class="bi bi-arrow-left"></i> Back
                </a>
            </c:otherwise>
        </c:choose>
    </div>
</div>

<c:if test="${empty complaints}">
    <section class="ui-window">
        <div class="ui-window-body">
            <div class="empty-state">
                <span class="empty-state-icon"><i class="bi bi-inbox"></i></span>
                <div class="empty-state-title">No submissions yet</div>
                <div class="empty-state-text">This village has not submitted any complaints yet.</div>
            </div>
        </div>
    </section>
</c:if>

<div class="d-flex flex-column gap-3">
    <c:forEach var="complaint" items="${complaints}">
        <article class="ui-window">
            <div class="ui-window-header">
                <div class="ui-window-title">
                    <span class="ui-window-icon"><i class="bi bi-person-circle"></i></span>
                    <span><c:out value="${complaint.user.username}"/></span>
                    <span class="status-pill pill-primary fmt-enum"><c:out value="${complaint.type}"/></span>
                    <c:if test="${not empty complaint.otherType}">
                        <span class="status-pill pill-neutral"><c:out value="${complaint.otherType}"/></span>
                    </c:if>
                </div>
                <span class="small text-muted"><i class="bi bi-calendar3 me-1"></i> <span class="fmt-date"><c:out value="${complaint.createdAt}"/></span></span>
            </div>
            <div class="ui-window-body">
                <div class="meta-grid mb-3">
                    <div class="meta-tile">
                        <div class="meta-tile-label">Locality</div>
                        <div class="meta-tile-value"><c:out value="${complaint.user.village.name}"/></div>
                    </div>
                    <div class="meta-tile">
                        <div class="meta-tile-label">Submitted By</div>
                        <div class="meta-tile-value"><c:out value="${complaint.user.username}"/></div>
                    </div>
                </div>

                <div class="mb-3">
                    <div class="form-label">Description</div>
                    <div class="content-preview"><c:out value="${complaint.content}"/></div>
                </div>

                <div>
                    <div class="form-label text-primary">Images</div>
                    <div class="d-flex flex-wrap gap-2 mt-1">
                        <c:forEach var="photo" items="${complaint.photos}">
                            <img src="${pageContext.request.contextPath}/photos/${photo.id}"
                                 class="photo-thumb" alt="submission photo"
                                 onclick="openLightbox(this.src)"/>
                        </c:forEach>
                        <c:if test="${empty complaint.photos}">
                            <div class="gallery-empty w-100" style="padding:1.25rem;">
                                <span class="gallery-empty-icon" style="font-size:1.6rem;"><i class="bi bi-image"></i></span>
                                <div class="small text-muted">No images uploaded</div>
                            </div>
                        </c:if>
                    </div>
                </div>
            </div>
        </article>
    </c:forEach>
</div>

<div class="lightbox" id="lightbox" onclick="closeLightbox()">
    <span class="lightbox-close">&times;</span>
    <img id="lightboxImg" src="" alt="Full size"/>
</div>

<script>
    function openLightbox(src) {
        const lightbox = document.getElementById('lightbox');
        const lightboxImg = document.getElementById('lightboxImg');
        lightboxImg.src = src;
        lightbox.classList.add('active');
    }

    function closeLightbox() {
        document.getElementById('lightbox').classList.remove('active');
    }
</script>

<%@ include file="fragments/shell-bottom.jspf" %>
