<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="jakarta.tags.core" prefix="c" %>
<c:set var="pageTitle" value="Complaint #${complaint.id}"/>
<c:set var="pageSubtitle" value="Submitted Complaint Details"/>
<c:set var="localityDisplay" value="${complaint.user.village.name}"/>
<c:set var="activeNav" value="my-complaints"/>
<%@ include file="fragments/user-shell-top.jspf" %>

<div class="page-header-bar">
    <div>
        <h1 class="page-header-title"><i class="bi bi-file-earmark-text text-primary"></i> Complaint Details</h1>
        <p class="page-header-sub">Case record #<c:out value="${complaint.id}"/> &middot; <c:out value="${complaint.user.village.name}"/></p>
    </div>
    <div class="page-header-actions">
        <a href="${pageContext.request.contextPath}/complaints/my" class="btn btn-secondary btn-sm">
            <i class="bi bi-arrow-left"></i> Back to My Complaints
        </a>
    </div>
</div>

<div class="split-workspace">
    <div class="d-flex flex-column gap-3">
        <section class="ui-window">
            <div class="ui-window-header">
                <div class="ui-window-title">
                    <span class="ui-window-icon"><i class="bi bi-info-square"></i></span>
                    <span>Case Metadata</span>
                </div>
                <span class="status-pill pill-primary fmt-enum"><c:out value="${complaint.type}"/></span>
            </div>
            <div class="ui-window-body">
                <div class="meta-grid">
                    <div class="meta-tile">
                        <div class="meta-tile-label">Complaint ID</div>
                        <div class="meta-tile-value">#<c:out value="${complaint.id}"/></div>
                    </div>
                    <div class="meta-tile">
                        <div class="meta-tile-label">Complaint Type</div>
                        <div class="meta-tile-value">
                            <span class="fmt-enum"><c:out value="${complaint.type}"/></span>
                            <c:if test="${not empty complaint.otherType}">
                                <span class="status-pill pill-neutral ms-1"><c:out value="${complaint.otherType}"/></span>
                            </c:if>
                        </div>
                    </div>
                    <div class="meta-tile">
                        <div class="meta-tile-label">Locality</div>
                        <div class="meta-tile-value"><c:out value="${complaint.user.village.name}"/></div>
                    </div>
                    <div class="meta-tile">
                        <div class="meta-tile-label">Submitted By</div>
                        <div class="meta-tile-value"><c:out value="${complaint.user.username}"/></div>
                    </div>
                    <div class="meta-tile">
                        <div class="meta-tile-label">Created Date</div>
                        <div class="meta-tile-value fmt-date"><c:out value="${complaint.createdAt}"/></div>
                    </div>
                </div>
            </div>
        </section>

        <section class="ui-window">
            <div class="ui-window-header">
                <div class="ui-window-title">
                    <span class="ui-window-icon slate"><i class="bi bi-card-text"></i></span>
                    <span>Description</span>
                </div>
            </div>
            <div class="ui-window-body">
                <div class="content-preview"><c:out value="${complaint.content}"/></div>
            </div>
        </section>
    </div>

    <section class="ui-window">
        <div class="ui-window-header">
            <div class="ui-window-title">
                <span class="ui-window-icon"><i class="bi bi-images"></i></span>
                <span>Evidence Images</span>
            </div>
            <c:if test="${not empty complaint.photos}">
                <span class="status-pill pill-neutral">${complaint.photos.size()} photo(s)</span>
            </c:if>
        </div>
        <div class="ui-window-body">
            <c:choose>
                <c:when test="${not empty complaint.photos}">
                    <div class="evidence-gallery">
                        <div class="gallery-preview" onclick="openGalleryModal(0)">
                            <img id="galleryPreviewImg" src="${pageContext.request.contextPath}/photos/${complaint.photos[0].id}" alt="Preview"/>
                            <div class="gallery-controls">
                                <span class="gallery-counter" id="galleryCounter">1 of ${complaint.photos.size()}</span>
                                <span class="badge bg-dark bg-opacity-75"><i class="bi bi-arrows-fullscreen"></i> Expand</span>
                            </div>
                        </div>
                        <div class="gallery-thumbnails">
                            <c:forEach var="photo" items="${complaint.photos}" varStatus="loop">
                                <img src="${pageContext.request.contextPath}/photos/${photo.id}"
                                     class="gallery-thumb ${loop.index == 0 ? 'active' : ''}"
                                     alt="Thumbnail ${loop.index + 1}"
                                     onclick="selectImage(${loop.index}, this)"/>
                            </c:forEach>
                        </div>
                    </div>
                </c:when>
                <c:otherwise>
                    <div class="gallery-empty">
                        <span class="gallery-empty-icon"><i class="bi bi-image"></i></span>
                        <p class="m-0">No evidence images uploaded.</p>
                    </div>
                </c:otherwise>
            </c:choose>
        </div>
    </section>
</div>

<div class="gallery-modal" id="galleryModal">
    <div class="modal-content">
        <div class="modal-image-wrapper">
            <img id="modalImg" src="" alt="Full size"/>
            <div class="modal-toolbar">
                <button type="button" class="modal-toolbar-btn" onclick="zoomIn()" title="Zoom In">
                    <i class="bi bi-zoom-in"></i>
                </button>
                <button type="button" class="modal-toolbar-btn" onclick="zoomOut()" title="Zoom Out">
                    <i class="bi bi-zoom-out"></i>
                </button>
                <button type="button" class="modal-toolbar-btn" onclick="resetZoom()" title="Reset Zoom">
                    <i class="bi bi-arrows-angle-contract"></i>
                </button>
                <button type="button" class="modal-toolbar-btn" onclick="downloadImage()" title="Download">
                    <i class="bi bi-download"></i> Download
                </button>
            </div>
            <button type="button" class="modal-close" onclick="closeGalleryModal()">&times;</button>
            <button type="button" class="modal-nav prev" onclick="prevImage()">&#10094;</button>
            <button type="button" class="modal-nav next" onclick="nextImage()">&#10095;</button>
        </div>
        <div class="modal-footer">
            <span class="modal-counter" id="modalCounter">1 of 1</span>
            <span class="modal-zoom-info" id="zoomInfo">100%</span>
        </div>
    </div>
</div>

<script>
    const photoUrls = [
        <c:forEach var="photo" items="${complaint.photos}" varStatus="loop">
            "${pageContext.request.contextPath}/photos/${photo.id}"<c:if test="${!loop.last}">,</c:if>
        </c:forEach>
    ];
    let currentIndex = 0;
    let currentZoom = 1;

    function selectImage(index, thumb) {
        currentIndex = index;
        currentZoom = 1;
        const preview = document.getElementById('galleryPreviewImg');
        preview.style.transform = 'scale(1)';
        preview.src = photoUrls[index];
        document.querySelectorAll('.gallery-thumb').forEach(t => t.classList.remove('active'));
        if (thumb) thumb.classList.add('active');
        document.getElementById('galleryCounter').textContent = (index + 1) + ' of ' + photoUrls.length;
    }

    function openGalleryModal(index) {
        currentIndex = index;
        currentZoom = 1;
        const modal = document.getElementById('galleryModal');
        const img = document.getElementById('modalImg');
        img.src = photoUrls[index];
        img.style.transform = 'scale(1)';
        document.getElementById('modalCounter').textContent = (index + 1) + ' of ' + photoUrls.length;
        document.getElementById('zoomInfo').textContent = '100%';
        modal.classList.add('active');
        document.addEventListener('keydown', handleKeyDown);
    }

    function closeGalleryModal() {
        document.getElementById('galleryModal').classList.remove('active');
        document.removeEventListener('keydown', handleKeyDown);
        resetZoom();
    }

    function prevImage() {
        if (photoUrls.length === 0) return;
        currentIndex = (currentIndex - 1 + photoUrls.length) % photoUrls.length;
        currentZoom = 1;
        updateModalImage();
    }

    function nextImage() {
        if (photoUrls.length === 0) return;
        currentIndex = (currentIndex + 1) % photoUrls.length;
        currentZoom = 1;
        updateModalImage();
    }

    function updateModalImage() {
        const img = document.getElementById('modalImg');
        img.style.opacity = '0';
        setTimeout(() => {
            img.src = photoUrls[currentIndex];
            img.style.transform = 'scale(1)';
            img.style.opacity = '1';
        }, 200);
        document.getElementById('modalCounter').textContent = (currentIndex + 1) + ' of ' + photoUrls.length;
        document.getElementById('zoomInfo').textContent = '100%';
    }

    function handleKeyDown(e) {
        const modal = document.getElementById('galleryModal');
        if (!modal.classList.contains('active')) return;
        if (e.key === 'Escape') closeGalleryModal();
        if (e.key === 'ArrowLeft') prevImage();
        if (e.key === 'ArrowRight') nextImage();
    }

    function zoomIn() {
        currentZoom = Math.min(currentZoom + 0.25, 3);
        applyZoom();
    }

    function zoomOut() {
        currentZoom = Math.max(currentZoom - 0.25, 0.5);
        applyZoom();
    }

    function resetZoom() {
        currentZoom = 1;
        applyZoom();
    }

    function applyZoom() {
        const img = document.getElementById('modalImg');
        img.style.transform = 'scale(' + currentZoom + ')';
        document.getElementById('zoomInfo').textContent = Math.round(currentZoom * 100) + '%';
    }

    function downloadImage() {
        const url = photoUrls[currentIndex];
        fetch(url)
            .then(res => res.blob())
            .then(blob => {
                const blobUrl = URL.createObjectURL(blob);
                const a = document.createElement('a');
                a.href = blobUrl;
                a.download = 'evidence_' + (currentIndex + 1) + '.jpg';
                document.body.appendChild(a);
                a.click();
                document.body.removeChild(a);
                URL.revokeObjectURL(blobUrl);
            })
            .catch(() => {
                window.open(url, '_blank');
            });
    }
</script>

<%@ include file="fragments/shell-bottom.jspf" %>
