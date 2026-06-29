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

    <main class="container" style="max-width: 700px; margin-top: 50px;">
        <div class="card">
            <h1>글쓰기 페이지</h1>
            
            <form action="/brd/insert" method="post" enctype="multipart/form-data">
                <label>제목:</label>
                <input type="text" name="title" placeholder="제목을 입력하세요.">
                
                <label>작성자 :</label>
                <input type="text" name="writer" value="${ses.id }" readonly="readonly" style="background-color: #f5f5f5; color: #777; cursor: not-allowed;">
                
                <label>내용:</label>
                <textarea rows="10" cols="30" name="contents" placeholder="내용을 입력하세요." style="resize: vertical;"></textarea>
                
                <label>file:</label>
                <input type="file" name="imagefile" style="margin-bottom: 20px; display: block;">
                
                <div style="display: flex; gap: 10px;">
                    <button type="submit" class="btn" style="flex: 1;">등록</button>
                    <button type="reset" class="btn btn-secondary" style="flex: 1;">취소</button>
                </div>
            </form>
        </div>
    </main>

</body>
</html>