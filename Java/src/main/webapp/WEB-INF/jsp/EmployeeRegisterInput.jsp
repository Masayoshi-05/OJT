<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
	<%@ page import="definition.key.ErrorKeys" %>
	<%@ page import="definition.key.EmployeeKeys" %>
	<%@ page import="definition.path.Paths" %>
		<!DOCTYPE html>
		<html lang="ja">

		<head>
			<meta charset="UTF-8">

			<title>入力画面</title>

			<link rel="stylesheet" href="css/style.css">

			<script src="script/EmployeeValidator.js" ></script>

		</head>

		<body>
			<div class="page-header">
				<h2>社員情報を入力</h2>
				<a href="<%= request.getContextPath() %><%= Paths.LIST_SERVLET_PATH %>">
					<一覧表示画面に戻る </a>
			</div>

			<form id="employeeForm" action="<%= request.getContextPath() %><%= Paths.REGISTER_CONFIRM_SERVLET_PATH %>" method="post">

				<div class="form-row">
					<label for="employeeNum">社員番号*</label>

					<div class="input-area">
						<input type="text" id="employeeNum" name="<%= EmployeeKeys.EMPLOYEE_NUM %>"
							value="${sessionScope.employee.employeeNum}" maxlength="4" placeholder="(例)1234">
						<div class="error-message" id="employeeNumError">
							${validationErrors.employeeNumError}
							${duplicationErrors.employeeNumError}
						</div>
					</div>
				</div>

				<div class="form-row">
					<label>姓・名(漢字)*</label>

					<div class="input-area">
						<div class="name-inputs">
							<input type="text" id="kanjiLastName" name="<%= EmployeeKeys.KANJI_LAST_NAME %>"
								value="${sessionScope.employee.kanjiLastName}" placeholder="(例)山田" maxlength="30">

							<input type="text" id="kanjiFirstName" name="<%= EmployeeKeys.KANJI_FIRST_NAME %>"
								value="${sessionScope.employee.kanjiFirstName}" maxlength="30" placeholder="(例)太郎">
						</div>
						<div class="error-message" id="kanjiNameError">
							${validationErrors.kanjiNameError}
						</div>
					</div>
				</div>

				<div class="form-row">
					<label>姓・名(ローマ字)*</label>

					<div class="input-area">
						<div class="name-inputs">
							<input type="text" id="romanLastName" name="<%= EmployeeKeys.ROMAN_LAST_NAME %>"
								value="${sessionScope.employee.romanLastName}" placeholder="(例)yamada" maxlength="30">

							<input type="text" id="romanFirstName" name="<%= EmployeeKeys.ROMAN_FIRST_NAME %>"
								value="${sessionScope.employee.romanFirstName}" placeholder="(例)taro" maxlength="30">
						</div>
						<div class="error-message" id="romanNameError">
							${validationErrors.romanNameError}
						</div>
					</div>
				</div>

				<div class="form-row">
					<label for="email">メールアドレス</label>

					<div class="input-area">
						<input type="text" id="email" name="<%= EmployeeKeys.EMAIL %>" value="${sessionScope.employee.email}"
							maxlength="100" placeholder="(例)yamada.taro@example.com">
						<div class="error-message" id="emailError">
							${validationErrors.emailError}
							${duplicationErrors.emailError}
						</div>
					</div>
				</div>

				<div class="form-row">
					<label for="birthday">生年月日</label>

					<div class="input-area">
						<input type="date" id="birthday" name="<%= EmployeeKeys.BIRTHDAY %>"
							value="${sessionScope.employee.birthday}">
						<div class="error-message" id="birthdayError">
							${validationErrors.birthdayError}
						</div>
					</div>
				</div>

				<div class="form-row">
					<label for="joinDate">入社年月日</label>

					<div class="input-area">
						<input type="date" id="joinDate" name="<%= EmployeeKeys.JOIN_DATE %>"
							value="${sessionScope.employee.joinDate}">
						<div class="error-message" id="joinDateError">
							${validationErrors.joinDateError}
						</div>
					</div>
				</div>

				<div class="required-text">
					*は入力必須項目
				</div>
				<div class="single-button-area">
					<button type="submit">確認</button>
				</div>
			</form>
			<script>
				const form =
					document.getElementById("employeeForm");

				form.addEventListener("submit", function (event) {
					let hasError = false;

					const employeeNum = document.getElementById("employeeNum").value;
					const employeeNumError = validateEmployeeNum(employeeNum);
					document.getElementById("employeeNumError").textContent = employeeNumError;
					if (employeeNumError !== "") {
						hasError = true;
					}

					const kanjiLastName = document.getElementById("kanjiLastName").value;
					const kanjiFirstName = document.getElementById("kanjiFirstName").value;
					const kanjiNameError = validateKanjiName(kanjiLastName, kanjiFirstName);
					document.getElementById("kanjiNameError").textContent = kanjiNameError;
					if (kanjiNameError !== "") {
						hasError = true;
					}

					const romanLastName = document.getElementById("romanLastName").value;
					const romanFirstName = document.getElementById("romanFirstName").value;
					const romanNameError = validateRomanName(romanLastName, romanFirstName);
					document.getElementById("romanNameError").textContent
						= romanNameError;
					if (romanNameError !== "") {
						hasError = true;
					}

					const email = document.getElementById("email").value;
					const emailError = validateEmail(email);
					document.getElementById("emailError").textContent = emailError;
					if (emailError !== "") {
						hasError = true;
					}

					const birthday = document.getElementById("birthday").value;
					const birthdayError = validateDate(birthday);
					document.getElementById("birthdayError").textContent = birthdayError;
					if (birthdayError !== "") {
						hasError = true;
					}

					const joinDate = document.getElementById("joinDate").value;
					const joinDateError = validateDate(joinDate);
					document.getElementById("joinDateError").textContent = joinDateError;
					if (joinDateError !== "") {
						hasError = true;
					}

					if (hasError) {
						event.preventDefault();
					}
				});

			</script>
		</body>

		</html>