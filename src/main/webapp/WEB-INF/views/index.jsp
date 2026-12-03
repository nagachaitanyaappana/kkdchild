<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="jakarta.tags.core" prefix="c" %>
<c:set var="pageTitle" value="User Management"/>
<c:set var="pageSubtitle" value="Registered Portal Accounts"/>
<c:set var="activeNav" value="dashboard"/>
<%@ include file="fragments/admin-shell-top.jspf" %>

<div class="split-workspace">
    <section class="ui-window">
        <div class="ui-window-header">
            <div class="ui-window-title">
                <span class="ui-window-icon"><i class="bi bi-people"></i></span>
                <span>Registered Users</span>
            </div>
            <span class="status-pill pill-neutral">${users.size()} users</span>
        </div>
        <div class="ui-window-body p-0">
            <div tabindex="0" role="region" aria-label="Users table" class="table-wrapper">
                <table class="data-table">
                    <thead>
                        <tr>
                            <th>ID</th>
                            <th>Username</th>
                            <th>Email</th>
                            <th>Created At</th>
                        </tr>
                    </thead>
                    <tbody>
                        <c:forEach var="user" items="${users}">
                            <tr>
                                <td><span class="status-pill pill-neutral">#<c:out value="${user.id}"/></span></td>
                                <td class="fw-semibold"><c:out value="${user.username}"/></td>
                                <td><c:out value="${user.email}"/></td>
                                <td><c:out value="${user.createdAt}"/></td>
                            </tr>
                        </c:forEach>
                    </tbody>
                </table>
            </div>
        </div>
    </section>

    <section class="ui-window">
        <div class="ui-window-header">
            <div class="ui-window-title">
                <span class="ui-window-icon"><i class="bi bi-person-plus"></i></span>
                <span>Add New User</span>
            </div>
        </div>
        <div class="ui-window-body">
            <form action="${pageContext.request.contextPath}/users" method="post" id="addUserForm">
                <input type="hidden" name="${_csrf.parameterName}" value="${_csrf.token}"/>
                <div class="mb-3">
                    <label for="username" class="form-label">Username</label>
                    <input type="text" class="form-control" id="username" name="username" required aria-required="true"/>
                </div>
                <div class="mb-3">
                    <label for="email" class="form-label">Email</label>
                    <input type="email" class="form-control" id="email" name="email" required aria-required="true"/>
                </div>
                <div class="mb-3">
                    <label for="password" class="form-label">Password</label>
                    <input type="password" class="form-control" id="password" name="password" required aria-required="true"/>
                </div>
                <div class="mb-3">
                    <label for="villageName" class="form-label">Village Name</label>
                    <input type="text" class="form-control" id="villageName" name="villageName" required aria-required="true"/>
                </div>
                <button type="submit" class="btn btn-primary w-100" id="addUserBtn">
                    <i class="bi bi-person-plus"></i> Add User
                </button>
            </form>
        </div>
    </section>
</div>

<script>
    const addUserForm = document.getElementById('addUserForm');
    if (addUserForm) {
        addUserForm.addEventListener('submit', function() {
            setLoading('addUserBtn', true);
        });
    }
</script>

<%@ include file="fragments/shell-bottom.jspf" %>
