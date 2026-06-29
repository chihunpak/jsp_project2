<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>JSP World</title>
<link rel="stylesheet" type="text/css" href="main.css">
</head>
<body>

    <header>
        <div class="container">
            <h1>JSP World</h1>
            <nav>
                <a href="/brd/register">글쓰기</a>
                <a href="/brd/list">리스트보기</a>
                <c:if test="${ses.id eq null}">
                    <a href="/user/register">회원가입</a>
                    <a href="/user/login" class="btn" style="padding: 5px 15px; margin-left: 20px;">로그인</a>
                </c:if>
            </nav>
        </div>
    </header>

    <main class="container">
        
        <c:if test="${ses.id ne null}">
            <div class="card">
                <h2>환영합니다!</h2>
                <p style="margin-bottom: 15px;">
                    <strong>${ses.id}</strong>님 접속 중 (마지막 접속일: ${ses.lastlogin})
                </p>
                <div>
                    <a href="/user/modify" class="btn">회원정보수정</a>
                    <a href="/user/logout" class="btn btn-secondary">로그아웃</a>
                </div>
            </div>
        </c:if>

        <div class="card">
            <h2>Welcome to JSP World~!!</h2>
        </div>

    </main>

    <footer>
        <div class="container">
            <p>&copy; 2026 JSP World. All rights reserved.</p>
        </div>
    </footer>

    <script type="text/javascript">
        const login_msg = `<c:out value="${param.login_msg}"></c:out>`;
        if(login_msg == 'notUser'){
            alert('로그인 정보가 일치하지 않습니다.');
            location.href="/";
        }
        const update_msg = `<c:out value="${param.update_msg}"></c:out>`;
        if(update_msg == 'OK'){
            alert('회원정보 수정 완료! 다시 로그인해주세요.');
            location.href="/";
        }
        const delete_msg = `<c:out value="${param.delete_msg}"></c:out>`;
        if(delete_msg == 'OK'){
            alert('회원삭제 완료!');
            location.href="/";
        }
    </script>
</body>
</html>