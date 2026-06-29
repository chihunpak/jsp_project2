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

    <main class="container" style="max-width: 800px; margin-top: 30px;">
        <div class="card">
            <h1>게시글 상세 페이지</h1>
            
            <div style="text-align: center; margin-bottom: 20px;">
                <img alt="" src="/_fileUpload/${board.imagefile }" style="max-width: 100%; height: auto; border-radius: 4px; border: 1px solid #e0e0e0;">
            </div>
            
            <table>
                <tbody>
                    <tr>
                        <th style="width: 150px;">no.</th>
                        <td>${board.bno }</td>
                    </tr>
                    <tr>
                        <th>title</th>
                        <td>${board.title }</td>
                    </tr>
                    <tr>
                        <th>writer</th>
                        <td>${board.writer }</td>
                    </tr>
                    <tr>
                        <th>regdate</th>
                        <td>${board.regdate }</td>
                    </tr>
                    <tr>
                        <th>moddate</th>
                        <td>${board.moddate }</td>
                    </tr>
                    <tr>
                        <th>contents</th>
                        <td style="white-space: pre-wrap; min-height: 150px; vertical-align: top;">${board.contents }</td>
                    </tr>
                </tbody>
            </table>
            
            <div style="display: flex; gap: 10px; margin-top: 20px; margin-bottom: 30px;">
                <c:if test="${ses.id eq board.writer }">
                    <a href="/brd/modify?bno=${board.bno }" style="text-decoration: none;"><button type="button" class="btn">수정</button></a>
                    <a href="/brd/delete?bno=${board.bno }" style="text-decoration: none;"><button type="button" class="btn btn-secondary">삭제</button></a> 	
                </c:if>
                <a href="/brd/list" style="text-decoration: none; margin-left: auto;"><button type="button" class="btn btn-secondary">리스트</button></a>
            </div>
            
            <div class="card" style="background-color: #fcfcfc; padding: 20px; border-color: #e8f5e9;">
                <h3 style="color: #2E7D32; margin-bottom: 15px;">댓글 입력</h3>
                <input type="text" id="cmtWriter" value="${ses.id }" placeholder="writer...">
                <textarea rows="3" cols="30" id="cmtText" placeholder="Add Comment..." style="resize: vertical;"></textarea>
                <button type="button" id="cmtAddBtn" class="btn" style="width: 100%; margin-top: 5px;">post</button>
            </div>
            
            <div id="commentLine" style="margin-top: 25px;">
                <div class="card" style="padding: 15px; margin-bottom: 10px; border-left: 4px solid #2E7D32;">
                    <div style="font-size: 0.85em; color: #666; margin-bottom: 8px;">cno, bno, writer, regdate</div>
                    <div style="display: flex; gap: 10px; align-items: center;">
                        <input type="text" value="contents..." style="margin-bottom: 0; flex: 1;">
                        <button type="button" class="btn" style="padding: 8px 15px; white-space: nowrap;">수정</button>
                        <button type="button" class="btn btn-secondary" style="padding: 8px 15px; white-space: nowrap;">삭제</button>
                    </div>
                </div>
            </div>
            
        </div>
    </main>
	
    <script type="text/javascript">
        const bno = `<c:out value="${board.bno}" />`;
        const sesId = `<c:out value="${ses.id}" />`;
    </script>
		
    <script type="text/javascript" src="/resources/boardDetails_comment.js"></script>
	
    <script type="text/javascript">
        printCommentList(bno);
    </script>
	
</body>
</html>