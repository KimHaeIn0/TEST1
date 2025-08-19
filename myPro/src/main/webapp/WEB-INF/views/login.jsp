<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8" session="false"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>
<c:set var="contextPath" value="${pageContext.request.contextPath}" />

<!DOCTYPE html>
<html lang="ko">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<link rel="stylesheet" href="${contextPath}/header.css">
<title>로그인 - FOOTBALL ANALYTICS</title>

<style>
body {
	font-family: 'Segoe UI', sans-serif;
	margin: 0;
	background: #f9f9f9;
}

header {
	display: flex;
	justify-content: space-between;
	align-items: center;
	background: #2e8b57;
	color: #fff;
	padding: 15px 30px;
	box-shadow: 0 2px 5px rgba(0, 0, 0, .1);
}

header .menu a {
	color: #fff;
	text-decoration: none;
	margin-left: 20px;
}

header .menu a:hover {
	color: #ffd700;
}

.login-box {
	width: 400px;
	margin: 80px auto;
	background: #fff;
	padding: 30px;
	border-radius: 12px;
	box-shadow: 0 4px 16px rgba(0, 0, 0, .1);
	text-align: center;
}

@media ( max-width :480px) {
	.login-box {
		width: 90%;
		margin: 50px auto;
		padding: 20px;
	}
}

.login-box h2 {
	margin-bottom: 25px;
	color: #2e8b57;
}

input[type="text"], input[type="password"] {
	width: 90%;
	padding: 12px;
	margin-bottom: 15px;
	border: 1px solid #ccc;
	border-radius: 8px;
	font-size: 1em;
	outline: none;
}

input[type="text"]:focus, input[type="password"]:focus {
	border: 2px solid #2e8b57;
	background: #f0fff5;
}

button[type="submit"] {
	width: 100%;
	background: #2e8b57;
	color: #fff;
	border: 0;
	padding: 12px;
	border-radius: 8px;
	font-size: 1em;
	cursor: pointer;
	margin-top: 15px;
	transition: background-color .3s;
}

button[type="submit"]:hover {
	background: #276644;
}

.login-links {
	margin-top: 15px;
	font-size: .9em;
}

.login-links a {
	color: #2e8b57;
	text-decoration: none;
	margin: 0 5px;
}

.login-links a:hover {
	text-decoration: underline;
}

.social-login {
	margin-top: 25px;
	display: flex;
	flex-direction: column;
	gap: 10px;
}

.social-login button {
	display: flex;
	align-items: center;
	justify-content: center;
	padding: 12px 16px;
	border: 0;
	border-radius: 8px;
	font-size: .95em;
	font-weight: 500;
	cursor: pointer;
	transition: background-color .3s, transform .2s;
}

.social-login button:hover {
	transform: translateY(-2px);
}

.google-btn {
	background: #fff;
	color: #000;
	border: 1px solid #ccc;
}

.kakao-btn {
	background: #fee500;
	color: #3c1e1e;
}

.naver-btn {
	background: #03c75a;
	color: #fff;
}

.social-login img {
	width: 20px;
	height: 20px;
	margin-right: 12px;
}

footer {
	background: #2e8b57;
	color: #fff;
	text-align: center;
	padding: 10px;
	margin-top: 40px;
}
</style>
</head>
<body>
	<header>
		<div>
			<strong> <a href="${contextPath}/main.do"
				style="text-decoration: none; color: inherit;"> &#x26BD;
					FOOTBALL ANALYTICS &#x26BD; </a>
			</strong>
		</div>
		<div class="menu">
			<a href="${contextPath}/team.html">팀 비교</a> <a
				href="${contextPath}/player.html">선수 분석</a> <a
				href="${contextPath}/ranking.html">순위</a> <a
				href="${contextPath}/member/loginForm.do">로그인</a>
		</div>
	</header>

	<div class="login-box">
		<h2>로그인</h2>
		<form method="post" action="${contextPath}/member/login.do"
			accept-charset="UTF-8">
			<input type="text" name="id" placeholder="아이디" required /> <br>
			<input type="password" name="pwd" placeholder="비밀번호" required /> <br>
			<button type="submit">로그인</button>
		</form>

		<div class="login-links">
			<a href="${contextPath}/member/signup.do">회원가입</a> ㅣ <a
				href="${contextPath}/member/findId.do">아이디 찾기</a> ㅣ <a
				href="${contextPath}/member/findPwd.do">비밀번호 찾기</a>
		</div>

		<div class="social-login">
			<button class="google-btn" type="button">
				<img src="${contextPath}/images/구글로고.png" alt="Google 아이콘">
				Google로 로그인
			</button>
			<button class="kakao-btn" type="button">
				<img src="${contextPath}/images/카카오 로고.png" alt="Kakao 아이콘">
				Kakao로 로그인
			</button>
			<button class="naver-btn" type="button">
				<img src="${contextPath}/images/네이버 로고.png" alt="Naver 아이콘">
				Naver로 로그인
			</button>
		</div>
	</div>

	<footer>
		<p>&copy; 2025 FOOTBALL ANALYTICS | All Rights Reserved</p>
	</footer>
</body>
</html>