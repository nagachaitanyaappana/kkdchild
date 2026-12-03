<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="jakarta.tags.core" prefix="c" %>
<c:set var="pageTitle" value="Submit Complaint"/>
<c:set var="pageSubtitle" value="${localityName} Dashboard"/>
<c:set var="localityDisplay" value="${localityName}"/>
<c:set var="activeNav" value="submit"/>
<%@ include file="fragments/user-shell-top.jspf" %>

<div class="page-header-bar">
    <div>
        <h1 class="page-header-title"><i class="bi bi-file-earmark-plus text-primary"></i> Submit Your Complaint</h1>
        <p class="page-header-sub">Report child protection incidents with supporting details and photographic evidence.</p>
    </div>
    <div class="page-header-actions">
        <a href="${pageContext.request.contextPath}/complaints/my" class="btn btn-secondary btn-sm">
            <i class="bi bi-list-check"></i> View My Complaints
        </a>
    </div>
</div>

<div class="split-workspace">
    <section class="ui-window">
        <div class="ui-window-header">
            <div class="ui-window-title">
                <span class="ui-window-icon"><i class="bi bi-pencil-square"></i></span>
                <span>Complaint Form</span>
            </div>
            <span class="status-pill pill-primary"><c:out value="${localityName}"/></span>
        </div>

        <div class="ui-window-body">
            <div id="formAlert"></div>

            <form id="complaintForm">
                <div class="mb-3">
                    <label for="complaintType" class="form-label">Complaint Type</label>
                    <select class="form-select" id="complaintType" name="type" required>
                        <option value="">Select complaint type...</option>
                        <option value="CHILD_MARRIAGE">Child Marriage</option>
                        <option value="POCSO">POCSO</option>
                        <option value="CHILD_LABOUR">Child Labour</option>
                        <option value="SCHOOL_DROPOUTS">School Dropouts</option>
                        <option value="CHILD_NEGLIGENCY">Children Negligency</option>
                        <option value="HIV_INFECTION">HIV Infection</option>
                        <option value="ORPHANS">Orphans</option>
                        <option value="OTHER">Other</option>
                    </select>
                </div>

                <div class="mb-3" id="otherTypeGroup" style="display:none;">
                    <label for="otherType" class="form-label">Specify Issue Type</label>
                    <input type="text" class="form-control" id="otherType" name="otherType" placeholder="e.g. Child missing from home"/>
                </div>

                <div class="mb-3">
                    <label for="complaintContent" class="form-label">Complaint Details</label>
                    <textarea id="complaintContent" name="complaintContent" class="form-control" placeholder="Write your complaint here..." style="min-height: 200px;"></textarea>
                </div>

                <div class="mb-3">
                    <label class="form-label" for="photos">Upload Photos</label>
                    <div class="upload-zone">
                        <i class="bi bi-cloud-upload" style="font-size: 2rem; color: var(--primary);"></i>
                        <div class="fw-semibold mt-2">Select evidence photos</div>
                        <div class="small text-muted mb-2">Attach clear images related to the incident</div>
                        <input type="file" class="form-control form-control-sm" id="photos" name="photos" multiple accept="image/*"/>
                    </div>
                    <div class="preview-grid mt-3" id="previewGrid"></div>
                </div>

                <div class="d-flex justify-content-end pt-2">
                    <button type="submit" class="btn btn-primary" id="submitComplaintBtn" onclick="setLoading('submitComplaintBtn', true)">
                        <i class="bi bi-send"></i> Submit Complaint
                    </button>
                </div>
            </form>
        </div>
    </section>

    <aside class="d-flex flex-column gap-3">
        <section class="ui-window">
            <div class="ui-window-header">
                <div class="ui-window-title">
                    <span class="ui-window-icon slate"><i class="bi bi-grid"></i></span>
                    <span>Reporting Categories</span>
                </div>
            </div>
            <div class="ui-window-body">
                <div class="category-guide-list">
                    <div class="info-card">
                        <div class="info-icon" aria-hidden="true">&#x1F9D1;</div>
                        <div>
                            <div class="info-title">Child Marriage</div>
                            <div class="info-text">Report early marriage concerns</div>
                        </div>
                    </div>
                    <div class="info-card">
                        <div class="info-icon" aria-hidden="true">&#x1F6E1;</div>
                        <div>
                            <div class="info-title">Child Safety</div>
                            <div class="info-text">Report child protection issues</div>
                        </div>
                    </div>
                    <div class="info-card">
                        <div class="info-icon" aria-hidden="true">&#x1F3EB;</div>
                        <div>
                            <div class="info-title">Education</div>
                            <div class="info-text">Report school dropout cases</div>
                        </div>
                    </div>
                    <div class="info-card">
                        <div class="info-icon" aria-hidden="true">&#x1F477;</div>
                        <div>
                            <div class="info-title">Child Labour</div>
                            <div class="info-text">Report children working cases</div>
                        </div>
                    </div>
                </div>
            </div>
        </section>

        <section class="ui-window">
            <div class="ui-window-header">
                <div class="ui-window-title">
                    <span class="ui-window-icon amber"><i class="bi bi-info-circle"></i></span>
                    <span>Submission Checklist</span>
                </div>
            </div>
            <div class="ui-window-body">
                <ul class="list-unstyled m-0 d-flex flex-column gap-2 small text-muted">
                    <li><i class="bi bi-check2-circle text-primary me-1"></i> Select the closest complaint category.</li>
                    <li><i class="bi bi-check2-circle text-primary me-1"></i> Describe dates, location, and observations clearly.</li>
                    <li><i class="bi bi-check2-circle text-primary me-1"></i> Attach at least one supporting image before submitting.</li>
                </ul>
            </div>
        </section>
    </aside>
</div>

<div class="lightbox" id="lightbox" onclick="closeLightbox()">
    <span class="lightbox-close">&times;</span>
    <img id="lightboxImg" src="" alt="Full size"/>
</div>

<script>
    const fileInput = document.getElementById('photos');
    const previewGrid = document.getElementById('previewGrid');
    const form = document.getElementById('complaintForm');
    const formAlert = document.getElementById('formAlert');
    const complaintType = document.getElementById('complaintType');
    const otherTypeGroup = document.getElementById('otherTypeGroup');
    const otherTypeInput = document.getElementById('otherType');
    let selectedFiles = [];

    complaintType.addEventListener('change', function () {
        if (this.value === 'OTHER') {
            otherTypeGroup.style.display = 'block';
            otherTypeInput.setAttribute('required', 'required');
        } else {
            otherTypeGroup.style.display = 'none';
            otherTypeInput.removeAttribute('required');
            otherTypeInput.value = '';
        }
    });

    fileInput.addEventListener('change', function () {
        const newFiles = Array.from(this.files).filter(f => f.type.startsWith('image/'));
        const existingNames = new Set(selectedFiles.map(f => f.name + '|' + f.size + '|' + f.lastModified));
        newFiles.forEach(f => {
            if (!existingNames.has(f.name + '|' + f.size + '|' + f.lastModified)) {
                selectedFiles.push(f);
            }
        });
        this.value = '';
        renderPreviews();
    });

    function renderPreviews() {
        previewGrid.innerHTML = '';
        selectedFiles.forEach((file, index) => {
            if (!file.type.startsWith('image/')) return;
            const url = URL.createObjectURL(file);

            const wrapper = document.createElement('div');
            wrapper.className = 'preview-item';
            wrapper.style.cssText = 'position:relative; display:inline-block;';

            const img = document.createElement('img');
            img.src = url;
            img.alt = file.name;
            img.style.cssText = 'width:84px; height:84px; object-fit:cover; border:1px solid var(--border); border-radius:0.5rem; cursor:pointer;';

            const btn = document.createElement('button');
            btn.type = 'button';
            btn.className = 'remove-btn';
            btn.innerHTML = '&times;';
            btn.title = 'Remove';
            btn.style.cssText = 'position:absolute; top:-6px; right:-6px; background:var(--danger); color:#fff; border:none; border-radius:50%; width:20px; height:20px; line-height:1; cursor:pointer;';
            btn.addEventListener('click', function (e) {
                e.preventDefault();
                e.stopPropagation();
                URL.revokeObjectURL(url);
                selectedFiles = selectedFiles.filter((_, i) => i !== index);
                renderPreviews();
            });

            wrapper.addEventListener('click', function (e) {
                if (e.target === btn || btn.contains(e.target)) return;
                openLightbox(url);
            });

            wrapper.appendChild(img);
            wrapper.appendChild(btn);
            previewGrid.appendChild(wrapper);
        });
    }

    function openLightbox(src) {
        const lightbox = document.getElementById('lightbox');
        const lightboxImg = document.getElementById('lightboxImg');
        lightboxImg.src = src;
        lightbox.classList.add('active');
    }

    function closeLightbox() {
        document.getElementById('lightbox').classList.remove('active');
    }

    function getCsrfToken() {
        const cookies = document.cookie.split(';');
        for (let i = 0; i < cookies.length; i++) {
            const parts = cookies[i].trim().split('=');
            if (parts[0] === '_csrf') {
                return decodeURIComponent(parts[1]);
            }
        }
        return null;
    }

    const ctx = "${pageContext.request.contextPath}";
    const jwt = localStorage.getItem("jwt");

    form.addEventListener('submit', function (e) {
        e.preventDefault();

        if (!jwt) {
            formAlert.innerHTML = '<div class="page-alert page-alert-error show"><i class="bi bi-exclamation-triangle-fill"></i><span>Session expired. Please log in again.</span></div>';
            setLoading("submitComplaintBtn", false);
            return;
        }

        const type = complaintType.value;
        if (!type) {
            formAlert.innerHTML = '<div class="page-alert page-alert-error show"><i class="bi bi-exclamation-triangle-fill"></i><span>Please select a complaint type.</span></div>';
            setLoading("submitComplaintBtn", false);
            return;
        }

        const otherType = otherTypeInput.value.trim();
        if (type === 'OTHER' && !otherType) {
            formAlert.innerHTML = '<div class="page-alert page-alert-error show"><i class="bi bi-exclamation-triangle-fill"></i><span>Please specify the issue type.</span></div>';
            setLoading("submitComplaintBtn", false);
            return;
        }

        const complaintContent = document.getElementById('complaintContent').value.trim();
        if (!complaintContent) {
            formAlert.innerHTML = '<div class="page-alert page-alert-error show"><i class="bi bi-exclamation-triangle-fill"></i><span>Please enter complaint details.</span></div>';
            setLoading("submitComplaintBtn", false);
            return;
        }

        const filesToSubmit = selectedFiles.length > 0 ? selectedFiles : Array.from(fileInput.files);
        if (filesToSubmit.length === 0) {
            formAlert.innerHTML = '<div class="page-alert page-alert-error show"><i class="bi bi-exclamation-triangle-fill"></i><span>Please select at least one photo.</span></div>';
            setLoading("submitComplaintBtn", false);
            return;
        }

        const formData = new FormData();
        formData.append('complaintContent', complaintContent);
        formData.append('type', type);
        formData.append('otherType', otherType);
        filesToSubmit.forEach(file => formData.append('photos', file));

        const headers = {};
        headers['Authorization'] = 'Bearer ' + jwt;

        const csrfToken = getCsrfToken();
        if (csrfToken) {
            headers['X-CSRF-TOKEN'] = csrfToken;
        }

        fetch(ctx + '/complaint', {
            method: 'POST',
            headers: headers,
            body: formData,
            credentials: 'same-origin'
        })
        .then(res => {
            if (!res.ok) {
                return res.text().then(text => {
                    throw new Error(text || 'Submission failed');
                });
            }
            return res.text();
        })
        .then(() => {
            formAlert.innerHTML = '<div class="page-alert page-alert-success show"><i class="bi bi-check-circle-fill"></i><span>Complaint submitted successfully!</span></div>';
            setTimeout(function() { setLoading("submitComplaintBtn", false); }, 500);
            form.reset();
            selectedFiles = [];
            previewGrid.innerHTML = '';
            otherTypeGroup.style.display = 'none';
        })
        .catch(err => {
            console.error(err);
            formAlert.innerHTML = '<div class="page-alert page-alert-error show"><i class="bi bi-exclamation-triangle-fill"></i><span>' + (err.message || 'Submission failed. Please try again.') + '</span></div>';
            setLoading("submitComplaintBtn", false);
        });
    });
</script>

<%@ include file="fragments/shell-bottom.jspf" %>
