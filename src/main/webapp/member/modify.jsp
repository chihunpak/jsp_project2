<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
    
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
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
            <h1>회원정보 수정 페이지</h1>
            
            <form action="/user/update" method="post">
                <label>id :</label>
                <input type="text" name="id" value="${ses.id }" readonly="readonly" style="background-color: #f5f5f5; color: #777; cursor: not-allowed;">
                
                <label>password :</label>
                <input type="password" name="pw" placeholder="password...">
                
                <label>email :</label>
                <input type="text" name="email" value="${ses.email }">
                
                <label>phone :</label>
                <input type="text" name="phone" value="${ses.phone }">
                
                <div style="margin-bottom: 15px; font-size: 0.9em; color: #666;">
                    최종로그인 : <span>${ses.lastlogin }</span><br>
                    등록일 : <span>${ses.regdate }</span>
                </div>
                
                <button type="submit" class="btn" style="width: 100%; margin-bottom: 10px;">회원정보수정</button>
                <a href="/user/remove"><button type="button" class="btn btn-secondary" style="width: 100%;">회원탈퇴</button></a>
            </form>
            
            <div style="margin-top: 15px; text-align: center;">
                <a href="/"><button class="btn btn-secondary" style="width: 100%;">home</button></a>
            </div>
        </div>
    </main>
    
    <script type="text/javascript">
        const update_msg = `<c:out value="${update_msg }"></c:out>`;
        if(update_msg == 'Fail'){
            alert('회원정보 수정이 실패하였습니다. 다시 시도해주세요.');
        }
        
        const delete_msg = `<c:out value="${delete_msg }"></c:out>`;
        if(delete_msg == 'Fail'){
            alert('회원삭제 실패!');
        }
    </script>

</body>
</html>