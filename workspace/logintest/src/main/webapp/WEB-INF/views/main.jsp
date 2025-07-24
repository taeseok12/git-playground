<%@ page contentType="text/html; charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="ko">
<head>
    <meta charset="UTF-8">
    <title>메인페이지</title>
    <link rel="stylesheet" href="https://maxcdn.bootstrapcdn.com/bootstrap/4.5.2/css/bootstrap.min.css">
    <style>
        body {
            margin: 0;
            padding: 0;
        }

        .navbar {
            margin-bottom: 0;
        }

        .content-wrapper {
            padding: 20px;
        }

        .footer {
            background-color: #222;
            color: white;
            padding: 10px 0;
            text-align: center;
            position: fixed;
            bottom: 0;
            width: 100%;
        }

        .sidebar {
            border: 1px solid #ddd;
            padding: 10px;
            background-color: #f8f9fa;
        }

        .sidebar a {
            display: block;
            margin: 5px 0;
            border-bottom: 1px solid #dee2e6;
            
        }

        .main-content {
            padding-left: 30px;
        }	
    </style>
</head>
<body>

<!-- 상단 네비게이션 -->
<nav class="navbar navbar-expand-lg navbar-dark bg-dark">
    <a class="navbar-brand" href="#">로고</a>
    
    <button class="navbar-toggler" type="button" data-toggle="collapse" data-target="#navbarContent"
            aria-controls="navbarContent" aria-expanded="false" aria-label="Toggle navigation">
        <span class="navbar-toggler-icon"></span>
    </button>

    <div class="collapse navbar-collapse justify-content-end" id="navbarContent">
        <div class="form-inline">
            <!-- <button class="btn btn-outline-light btn-sm mr-2">로그인</button> -->
            <a href="/login" class="btn btn-outline-light btn-sm mr-2">로그인</a>
            <!-- <button class="btn btn-outline-light btn-sm">회원가입</button> -->
            <a href="/register" class="btn btn-outline-light btn-sm">회원가입</a>
            
        </div>
    </div>
</nav>

<!-- 🟦 서브 메뉴바 (네비 아래, 콘텐츠 위) -->
<div class="bg-light border-bottom py-2">
    <div class="pl-2"> <!-- 왼쪽 여백 작게 (붙게) -->
        <ul class="nav">
            <li class="nav-item"><a class="nav-link text-dark" href="#">메인페이지</a></li>
            <li class="nav-item"><a class="nav-link text-dark" href="#">갤러리</a></li>
            <li class="nav-item"><a class="nav-link text-dark" href="#">외부데이터</a></li>
            <li class="nav-item"><a class="nav-link text-dark" href="#">게시판</a></li>
        </ul>
    </div>
</div>


<!-- 메인 영역 -->
<div class="container-fluid content-wrapper mt-3 pl-3">
    <div class="row">
        <div class="col-md-2">
            <h3 class="mb-3">사이드바</h3> 	
            <div class="sidebar p-2 border bg-white">
                <a href="#">사이드바 링크 1</a><br>
                <a href="#">사이드바 링크 2</a><br>
                <a href="#">사이드바 링크 3</a>
            </div>
        </div>

        <!-- 메인 콘텐츠 -->
        <div class="col-md-9 main-content">
            <h3>메인 콘텐츠</h3>
            <p>여기에 메인 콘텐츠가 들어갑니다.</p>
        </div>
    </div>
</div>



<!-- 푸터 -->
<div class="footer">
    © 2025 회사명. All rights reserved.
</div>

<script src="https://code.jquery.com/jquery-3.5.1.slim.min.js"></script>
<script src="https://cdn.jsdelivr.net/npm/bootstrap@4.5.2/dist/js/bootstrap.bundle.min.js"></script>

</body>
</html>



