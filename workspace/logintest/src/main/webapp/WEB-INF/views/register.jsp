<%@ page contentType="text/html;charset=UTF-8" %>
<!DOCTYPE html>
<html>
<head>
    <title>회원가입</title>
    <style>
        .register-container {
            width: 500px;
            margin: 50px auto;
            border: 5px double #ccc;
            padding: 20px;
            box-shadow: 5px 5px 10px #ccc;
        }
        table {
            width: 100%;
            border-collapse: collapse;
        }
        th {
            text-align: left;
            padding: 10px;
            background-color: #f0f0f0;
        }
        td {
            padding: 10px;
        }
        input[type="text"], input[type="password"], input[type="email"] {
            width: 95%;
            padding: 8px;
            border: 1px solid #ccc;
            background-color: #f9f9f9;
        }
        .btn {
            padding: 10px 20px;
            margin-right: 10px;
            border: none;
            cursor: pointer;
            font-weight: bold;
        }
        .btn-cancel {
            background-color: white;
            border: 1px solid #999;
        }
        .btn-register {
            background-color: #555;
            color: white;
        }
        .pw-confirm-btn {
            padding: 6px 10px;
            margin-left: 10px;
        }
    </style>
</head>
<body>

<div class="register-container">
    <h3>회원가입 양식</h3>
    <form action="register.do" method="post">
    <input type="hidden" name="${_csrf.parameterName}" value="${_csrf.token}" />
        <table>
            <tr>
                <th>이름</th>
                <td><input type="text" name="name"></td>
            </tr>
            <tr>
                <th>아이디</th>
                <td><input type="text" name="username"></td>
            </tr>
            <tr>
                <th>비밀번호</th>
                 <td>
			        <input type="password" name="password" oninput="validatePassword()" id="password">
			        <div id="pw-valid-msg" style="color: red; font-size: 0.9em; margin-top: 4px;"></div>
			    </td>
            </tr>
            <tr>
                <th>비밀번호 확	인</th>
			    <td>
			        <input type="password" name="confirmPassword" oninput="checkPasswordMatch()" id="confirmPassword">
			        <div id="pw-match-msg" style="color: red; font-size: 0.9em; margin-top: 4px;"></div>
			    </td>
            </tr>
            <tr>
                <th>이메일</th>
                <td><input type="email" name="email"></td>
            </tr>
        </table>
        <br>
        <div style="text-align: center;">

            <a href="/" class="btn btn-cancel">가입취소</a> 
            <button type="submit" class="btn btn-register">회원가입</button>
        </div>
    </form>
</div>

<script>
    function checkPassword() {
        const pw = document.querySelector('input[name="password"]').value;
        const confirmPw = document.querySelector('input[name="confirmPassword"]').value;
        if (pw !== confirmPw) {
            alert("비밀번호가 일치하지 않습니다.");
        } else {
            alert("비밀번호가 일치합니다.");
        }
    }
</script>

</body>
</html>
