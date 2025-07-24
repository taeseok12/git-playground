<%@ page contentType="text/html;charset=UTF-8" %>
<!DOCTYPE html>
<html>
<head>
    <title>로그인</title>
    <style>
        .login-container {
            width: 300px;
            margin: 100px auto;
            border: 5px double #ccc;
            padding: 30px;
            box-shadow: 5px 5px 10px #ccc;
        }
        .login-form {
            display: flex;
            flex-direction: column;
            gap: 10px;
        }
        .input-box {
            display: flex;
        }
        .input-box input {
            flex: 1;
            padding: 10px;
            font-size: 14px;
            border: 1px solid #ccc;
            background-color: #f5f5f5;
        }
        .login-button {
            width: 100%;
            padding: 10px;
            background-color: #d4910a;
            color: white;
            border: none;
            font-weight: bold;
            font-size: 14px;
            cursor: pointer;
        }
    </style>
</head>
<body>

<div class="login-container">
    <form class="login-form" action="login.do" method="post">
        <div class="input-box">
            <input type="text" name="userid" placeholder="아이디">
        </div>
        <div class="input-box">
            <input type="password" name="password" placeholder="비밀번호">
        </div>
        <button type="submit" class="login-button">로그인</button>
    </form>
</div>

</body>
</html>
