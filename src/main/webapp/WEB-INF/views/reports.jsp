<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="jakarta.tags.core" prefix="c" %>
<c:set var="pageTitle" value="Overall Reports"/>
<c:set var="pageSubtitle" value="District Analytics & Insights"/>
<c:set var="activeNav" value="reports"/>
<c:set var="includeCharts" value="true"/>
<%@ include file="fragments/admin-shell-top.jspf" %>

<div class="page-header-bar">
    <div>
        <h1 class="page-header-title"><i class="bi bi-bar-chart-line text-primary"></i> Overall Reports</h1>
        <p class="page-header-sub">Live complaint volume, division comparisons, and monthly reporting trends.</p>
    </div>
    <div class="page-header-actions">
        <a href="${pageContext.request.contextPath}/admin/reports/details?type=TOTAL" class="btn btn-secondary btn-sm">
            <i class="bi bi-table"></i> Detailed Breakdown
        </a>
    </div>
</div>

<div class="kpi-grid">
    <a href="${pageContext.request.contextPath}/admin/reports/details?type=TOTAL" class="kpi-box interactive text-decoration-none">
        <div class="kpi-top">
            <div>
                <div class="kpi-label">Total Complaints</div>
                <div class="kpi-value">${totalComplaints}</div>
            </div>
            <div class="kpi-icon"><i class="bi bi-file-earmark-text"></i></div>
        </div>
        <div class="kpi-footer">
            <span>View all submitted cases</span>
            <i class="bi bi-arrow-right"></i>
        </div>
    </a>

    <a href="${pageContext.request.contextPath}/admin/reports/details?type=PENDING" class="kpi-box tone-rose interactive text-decoration-none">
        <div class="kpi-top">
            <div>
                <div class="kpi-label">Pending Complaints</div>
                <div class="kpi-value">${pendingComplaints}</div>
            </div>
            <div class="kpi-icon"><i class="bi bi-exclamation-circle"></i></div>
        </div>
        <div class="kpi-footer">
            <span>Inspect pending localities</span>
            <i class="bi bi-arrow-right"></i>
        </div>
    </a>
</div>

<div class="bento-grid-2">
    <section class="ui-window">
        <div class="ui-window-header">
            <div class="ui-window-title">
                <span class="ui-window-icon"><i class="bi bi-pie-chart"></i></span>
                <span>Complaint Distribution by Type</span>
            </div>
        </div>
        <div class="ui-window-body">
            <div class="chart-box">
                <canvas id="typeChart"></canvas>
            </div>
        </div>
    </section>

    <section class="ui-window">
        <div class="ui-window-header">
            <div class="ui-window-title">
                <span class="ui-window-icon slate"><i class="bi bi-bar-chart"></i></span>
                <span>Complaints by Administrative Division</span>
            </div>
        </div>
        <div class="ui-window-body">
            <div class="chart-box">
                <canvas id="divisionChart"></canvas>
            </div>
        </div>
    </section>

    <section class="ui-window">
        <div class="ui-window-header">
            <div class="ui-window-title">
                <span class="ui-window-icon"><i class="bi bi-graph-up"></i></span>
                <span>Monthly Complaint Trend</span>
            </div>
        </div>
        <div class="ui-window-body">
            <div class="chart-box">
                <canvas id="trendChart"></canvas>
            </div>
        </div>
    </section>

    <section class="ui-window">
        <div class="ui-window-header">
            <div class="ui-window-title">
                <span class="ui-window-icon amber"><i class="bi bi-trophy"></i></span>
                <span>Top 5 Divisions</span>
            </div>
        </div>
        <div class="ui-window-body p-0">
            <div tabindex="0" role="region" aria-label="Top 5 divisions table" class="table-wrapper">
                <table class="data-table">
                    <thead>
                        <tr>
                            <th>Division</th>
                            <th>Total Complaints</th>
                        </tr>
                    </thead>
                    <tbody>
                        <c:forEach var="division" items="${topDivisions}" varStatus="loop">
                            <tr>
                                <td class="fw-semibold">${loop.index + 1}. <c:out value="${division.name}"/></td>
                                <td><span class="status-pill pill-primary"><c:out value="${division.count}"/></span></td>
                            </tr>
                        </c:forEach>
                        <c:if test="${empty topDivisions}">
                            <tr>
                                <td colspan="2" class="text-center text-muted py-4">No data available.</td>
                            </tr>
                        </c:if>
                    </tbody>
                </table>
            </div>
        </div>
    </section>
</div>

<section class="ui-window">
    <div class="ui-window-header">
        <div class="ui-window-title">
            <span class="ui-window-icon slate"><i class="bi bi-list-columns-reverse"></i></span>
            <span>Complaints by Type</span>
        </div>
    </div>
    <div class="ui-window-body p-0">
        <div tabindex="0" role="region" aria-label="Complaints by type table" class="table-wrapper">
            <table class="data-table">
                <thead>
                    <tr>
                        <th>Type</th>
                        <th>Count</th>
                    </tr>
                </thead>
                <tbody>
                    <c:forEach var="entry" items="${complaintsByType}">
                        <tr>
                            <td class="fw-semibold fmt-enum"><c:out value="${entry.key}"/></td>
                            <td><span class="status-pill pill-neutral"><c:out value="${entry.value}"/></span></td>
                        </tr>
                    </c:forEach>
                    <c:if test="${empty complaintsByType}">
                        <tr>
                            <td colspan="2" class="text-center text-muted py-4">No complaints yet.</td>
                        </tr>
                    </c:if>
                </tbody>
            </table>
        </div>
    </div>
</section>

<script>
    function formatEnumLabel(val) {
        if (!val || val === 'POCSO') return val;
        return val.replace(/_/g, ' ').toLowerCase()
            .replace(/\b\w/g, function (c) { return c.toUpperCase(); })
            .replace(/\bHiv\b/g, 'HIV');
    }

    const chartColors = {
        emerald: '#0d7a6c',
        amber: '#d97706',
        indigo: '#4f46e5',
        rose: '#e11d48',
        cyan: '#0891b2',
        violet: '#7c3aed',
        lime: '#65a30d',
        slate: '#475569'
    };

    const typeLabels = [];
    const typeData = [];
    <c:forEach var="entry" items="${complaintsByType}">
        typeLabels.push(formatEnumLabel('<c:out value="${entry.key}"/>'));
        typeData.push(${entry.value});
    </c:forEach>
    new Chart(document.getElementById('typeChart'), {
        type: 'doughnut',
        data: {
            labels: typeLabels,
            datasets: [{
                data: typeData,
                borderWidth: 2,
                borderColor: '#ffffff',
                backgroundColor: [
                    chartColors.emerald, chartColors.amber, chartColors.indigo,
                    chartColors.rose, chartColors.cyan, chartColors.violet,
                    chartColors.lime, chartColors.slate
                ]
            }]
        },
        options: {
            responsive: true,
            maintainAspectRatio: false,
            cutout: '58%',
            plugins: {
                legend: { position: 'bottom', labels: { boxWidth: 12, padding: 14 } }
            }
        }
    });

    const divisionLabels = [];
    const divisionData = [];
    <c:forEach var="entry" items="${complaintsByDivision}">
        divisionLabels.push('<c:out value="${entry.key}"/>');
        divisionData.push(${entry.value});
    </c:forEach>
    new Chart(document.getElementById('divisionChart'), {
        type: 'bar',
        data: {
            labels: divisionLabels,
            datasets: [{
                label: 'Complaints',
                data: divisionData,
                backgroundColor: chartColors.emerald,
                borderRadius: 6
            }]
        },
        options: {
            responsive: true,
            maintainAspectRatio: false,
            scales: {
                y: { beginAtZero: true, ticks: { stepSize: 1 } }
            },
            plugins: {
                legend: { display: false }
            }
        }
    });

    const trendLabels = [];
    const trendData = [];
    <c:forEach var="entry" items="${monthlyTrend}">
        trendLabels.push('<c:out value="${entry.key}"/>');
        trendData.push(${entry.value});
    </c:forEach>
    new Chart(document.getElementById('trendChart'), {
        type: 'line',
        data: {
            labels: trendLabels,
            datasets: [{
                label: 'Complaints',
                data: trendData,
                borderColor: chartColors.emerald,
                backgroundColor: 'rgba(13, 122, 108, 0.14)',
                borderWidth: 2.5,
                pointBackgroundColor: chartColors.emerald,
                fill: true,
                tension: 0.35
            }]
        },
        options: {
            responsive: true,
            maintainAspectRatio: false,
            scales: {
                y: { beginAtZero: true, ticks: { stepSize: 1 } }
            },
            plugins: {
                legend: { display: false }
            }
        }
    });
</script>

<%@ include file="fragments/shell-bottom.jspf" %>
