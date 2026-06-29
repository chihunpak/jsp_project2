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
            <h1>회원가입 페이지</h1>
            
            <form action="/user/insert" method="post">
                <label>id :</label>
                <input type="text" name="id" placeholder="ID...">
                
                <label>password :</label>
                <input type="password" name="pw" placeholder="password...">
                
                <label>email :</label>
                <input type="text" name="email" placeholder="test@test.com">
                
                <label>phone :</label>
                <input type="text" name="phone" placeholder="000-0000-0000">
                
                <button type="submit" class="btn" style="width: 100%; margin-top: 10px;">회원가입</button>
            </form>
            
            <div style="margin-top: 15px; text-align: center;">
                <a href="/"><button class="btn btn-secondary" style="width: 100%;">home</button></a>
            </div>
        </div>
    </main>

</body>
</html>