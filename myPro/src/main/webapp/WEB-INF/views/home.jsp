<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>
<%@ page session="false"%>
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" session="false" %>
<html>
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <link rel="stylesheet" href="header.css">
    <title>축구 전력 분석 프로그램</title>

<style>
body {
	font-family: 'Segoe UI', sans-serif;
	background-color: #f9f9f9;
	margin: 0;
	padding: 0;
	overflow-x: hidden;
	overflow-y: auto;
}

header {
	display: flex;
	flex-wrap: wrap;
	justify-content: space-between;
	align-items: center;
	background-color: #2e8b57;
	color: white;
	padding: 15px 30px;
	font-family: 'Segoe UI', sans-serif;
	box-shadow: 0 2px 5px rgba(0, 0, 0, 0.1);
}

header>div:first-child {
	font-size: 1.4em;
	font-weight: bold;
	flex: 1;
}

header .menu {
	display: flex;
	flex-wrap: wrap;
	justify-content: flex-end;
}

header .menu a {
	color: white;
	text-decoration: none;
	margin-left: 20px;
	font-size: 1em;
	transition: color 0.3s;
}

header .menu a:hover {
	color: #ffd700;
}

@media ( max-width : 767px) {
	header {
		flex-direction: column;
		align-items: center;
		padding: 20px;
		text-align: center;
	}
	header>div:first-child {
		margin-bottom: 15px;
	}
	header .menu {
		justify-content: center;
		width: 100%;
		gap: 10px;
	}
	header .menu a {
		margin: 5px 10px;
		font-size: 0.95em;
		display: inline-block;
	}
}

footer {
	background-color: #2e8b57;
	color: white;
	text-align: center;
	padding: 10px;
	margin-top: 40px;
}
</style>
</head>
<body>

	<header>
		<div>
			<strong>⚽ FOOTBALL ANALYTICS ⚽ </strong>
		</div>
		<div class="menu">
			<a href="team.jsp">팀 비교</a>
			<a href="player.jsp">선수 분석</a>
			<a href="ranking.jsp">순위</a>
			<a href="login.jsp">로그인</a>
		</div>
	</header>
	
<footer>
	<p>&copy; 2025 FOOTBALL ANALYTICS | All Rights Reserved</p>
</footer>

</body>
</html>
