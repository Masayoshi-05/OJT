<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
	<%@ page import="definition.key.ErrorKeys" %>
		<%@ page import="definition.key.EmployeeKeys" %>
		<%@ page import="definition.path.Paths" %>

			<!DOCTYPE html>
			<html lang="ja">

			<head>
				<meta charset="UTF-8">

				<title>確認画面</title>

				<link rel="stylesheet" href="css/style.css">
			</head>

			<body>

				<div class="message">以下の社員情報を削除いたします。よろしいですか？</div>

				<div class="form-row">
					<label>社員番号</label>
					<div class="display-rrea">
						<div class="display-value">${sessionScope.employee.employeeNum}</div>
						<div class="display-value"></div>
					</div>
				</div>

				<div class="form-row">
					<label>氏名(漢字)</label>
					<div class="display-area">
						<div class="display-value">
							<span>${sessionScope.employee.kanjiLastName}</span>
							<span>${sessionScope.employee.kanjiFirstName}</span>
						</div>
						<div class="display-value"></div>
					</div>
				</div>

				<div class="form-row">
					<label>氏名(ローマ字)</label>
					<div class="display-area">
						<div class="display-value">
							<span>${sessionScope.employee.romanLastName}</span>
							<span>${sessionScope.employee.romanFirstName}</span>
						</div>
						<div class="display-value"></div>
					</div>
				</div>

				<div class="form-row">
					<label>メールアドレス</label>

					<div class="display-area">
						<div class="display-value">${sessionScope.employee.email}</div>
						<div class="display-value"></div>
					</div>
				</div>

				<div class="form-row">
					<label>生年月日</label>
					<div class="display-area">
						<div class="display-value">${sessionScope.employee.birthday}</div>
						<div class="display-value"></div>
					</div>
				</div>

				<div class="form-row">
					<label>入社年月日</label>
					<div class="display-area">
						<div class="display-value">${sessionScope.employee.joinDate}</div>
						<div class="display-value"></div>
					</div>
				</div>

				<div class="double-button-area">
					<form action="<%= request.getContextPath() %><%= Paths.LIST_SERVLET_PATH %>" method="get">
						<button type="submit">一覧表示画面に戻る</button>
					</form>

					<form id="employeeForm" action="<%= request.getContextPath() %><%= Paths.DELETE_COMPLETE_SERVLET_PATH %>"
						method="post">
						<button type="submit">削除</button>
					</form>
				</div>
			</body>

			</html>