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
            <h1>수정 페이지</h1>
            
            <div style="text-align: center; margin-bottom: 20px;">
                <img alt="" src="/_fileUpload/${board.imagefile }" style="max-width: 100%; height: auto; border-radius: 4px; border: 1px solid #e0e0e0;">
            </div>
            
            <form action="/brd/update" method="post" enctype="multipart/form-data">
                <input type="hidden" name="imagefile" value="${board.imagefile }">
                
                <label>번호:</label>
                <input type="text" name="bno" value="${board.bno }" readonly="readonly" style="background-color: #f5f5f5; color: #777; cursor: not-allowed;">
                
                <label>제목:</label>
                <input type="text" name="title" value="${board.title }">
                
                <label>작성자 :</label>
                <input type="text" name="writer" value="${board.writer }" readonly="readonly" style="background-color: #f5f5f5; color: #777; cursor: not-allowed;">
                
                <div style="margin-bottom: 15px; font-size: 0.9em; color: #666;">
                    작성일 : <span>${board.regdate }</span><br>
                    수정일 : <span>${board.moddate }</span>
                </div>
                
                <label>내용:</label>
                <textarea rows="10" cols="30" name="contents" style="resize: vertical;">${board.contents }</textarea>
                
                <label>file:</label>
                <input type="file" name="newfile" style="margin-bottom: 20px; display: block;">
                
                <div style="display: flex; gap: 10px;">
                    <button type="submit" class="btn" style="flex: 1;">수정</button>
                    <a href="/brd/detail?bno=${board.bno }" style="flex: 1; text-decoration: none;"><button type="button" class="btn btn-secondary" style="width: 100%;">취소</button></a>
                </div>
            </form>
        </div>
    </main>

</body>
</html>