<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Insert title here</title>
<link rel="stylesheet" type="text/css" href="../main.css">
</head>
<body>

    <main class="container" style="max-width: 500px; margin-top: 50px;">
        <div class="card">
            <h1>로그인 페이지</h1>
            
            <form action="/user/join" method="post">
                <label>id :</label>
                <input type="text" name="id" placeholder="ID...">
                
                <label>password :</label>
                <input type="password" name="pw" placeholder="password...">
                
                <button type="submit" class="btn" style="width: 100%; margin-top: 10px;">로그인</button>
            </form>
        </div>
    </main>

</body>
</html>