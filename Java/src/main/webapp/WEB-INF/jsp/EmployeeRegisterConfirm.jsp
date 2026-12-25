<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
	<%@ page import="definition.key.ErrorKeys" %>
		<%@ page import="definition.key.EmployeeKeys" %>
		<%@ page import="definition.path.Paths" %>
		
		<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>

			<!DOCTYPE html>
			<html lang="ja">

			<head>
				<meta charset="UTF-8">

				<title>確認画面</title>

				<link rel="stylesheet" href="css/style.css">
			</head>

			<body>

				<div class="message">以下の内容で社員情報を登録いたします。よろしいですか？</div>

				<div class="form-row">
					<label>社員番号</label>
					<div class="display-area">
						<div class="display-value">
							<c:out value="${sessionScope.employee.employeeNum}"/>
						</div>
					</div>
				</div>

				<div class="form-row">
					<label>氏名(漢字)</label>
					<div class="display-area">
						<div class="display-value">
							<span><c:out value="${sessionScope.employee.kanjiLastName}"/></span>
							<span><c:out value="${sessionScope.employee.kanjiFirstName}"/></span>
						</div>
					</div>
				</div>

				<div class="form-row">
					<label>氏名(ローマ字)</label>
					<div class="display-area">
						<div class="display-value">
							<span><c:out value="${sessionScope.employee.romanLastName}"/></span>
							<span><c:out value="${sessionScope.employee.romanFirstName}"/></span>
						</div>
					</div>
				</div>

				<div class="form-row">
					<label>メールアドレス</label>
					<div class="display-area">
						<div class="display-value">
							<c:out value="${sessionScope.employee.email}"/>
						</div>
					</div>
				</div>

				<div class="form-row">
					<label>生年月日</label>
					<div class="display-area">
						<div class="display-value">
							<c:out value="${sessionScope.employee.birthday}"/>
						</div>
					</div>
				</div>

				<div class="form-row">
					<label>入社年月日</label>
					<div class="display-area">
						<div class="display-value">
							<c:out value="${sessionScope.employee.joinDate}"/>
						</div>
					</div>
				</div>

				<div class="double-button-area">
					<form action="<%= request.getContextPath() %><%= Paths.REGISTER_INPUT_SERVLET_PATH %>" method="post">
						<button type="submit">入力画面に戻る</button>
					</form>

					<form id="employeeForm" action="<%= request.getContextPath() %><%= Paths.REGISTER_COMPLETE_SERVLET_PATH %>"
						method="post">
						<button type="submit">登録</button>
					</form>
				</div>
			</body>

			</html>