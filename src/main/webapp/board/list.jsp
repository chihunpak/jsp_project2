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

    <main class="container" style="margin-top: 30px;">
        <div class="card">
            <h1>게시글 리스트 보기</h1>
            
            <div style="margin-bottom: 20px;">
                <form action="/brd/list" method="get" style="display: flex; gap: 10px; align-items: center; flex-wrap: wrap;">
                    <select name="type" style="width: auto; margin-bottom: 0;">
                        <option >Choose...</option>
                        <option value="t"> title </option>
                        <option value="w"> writer </option>
                        <option value="c"> contents </option>
                        <option value="twc"> all </option>
                    </select>	
                    
                    <input type="text" name="keyword" placeholder="keyword..." style="width: auto; max-width: 300px; margin-bottom: 0;">	
                    
                    <input type="hidden" name="pageNo" value="1">
                    <input type="hidden" name="qty" value="10">
                    <button type="submit" class="btn" style="padding: 10px 20px;">검색</button> 
                    <span style="font-size: 0.9em; color: #666; margin-left: 5px;">검색결과 : ${ph.totalCount }개</span>
                </form>
            </div>

            <table>
                <thead>
                    <tr>
                        <th style="width: 80px;">no.</th>
                        <th>title</th>
                        <th style="width: 150px;">writer</th>
                        <th style="width: 150px;">regdate</th>
                    </tr>
                </thead>
                <tbody>
                    <c:forEach items="${list }" var="board">
                        <tr>
                            <td>${board.bno }</td>
                            <td>
                                <a href="/brd/detail?bno=${board.bno }" style="text-decoration: none; color: #333; display: flex; align-items: center; gap: 10px;">
                                    <img alt="" src="/_fileUpload/th_${board.imagefile }" style="width: 40px; height: 40px; object-fit: cover; border-radius: 4px; border: 1px solid #e0e0e0; vertical-align: middle;">
                                    <span>${board.title }</span>
                                </a> 
                            </td>
                            <td>${board.writer }</td>
                            <td>${board.regdate }</td>
                        </tr>
                    </c:forEach>
                </tbody>
            </table>
            
            <div style="display: flex; justify-content: center; align-items: center; gap: 5px; margin-top: 25px;">
                <c:if test="${ph.prev }">
                    <a href="/brd/list?pageNo=${ph.startPage-1 }&qty=${10 }&type=${ph.pagingVO.type}&keyword=${ph.pagingVO.keyword}" style="display: inline-block; padding: 8px 12px; border: 1px solid #e0e0e0; text-decoration: none; color: #2E7D32; border-radius: 4px; font-weight: bold;"> < </a>
                </c:if>
                
                <c:forEach begin="${ph.startPage }" end="${ph.endPage }" var="i">
                    <a href="/brd/list?pageNo=${i }&qty=${10}&type=${ph.pagingVO.type}&keyword=${ph.pagingVO.keyword}" style="display: inline-block; padding: 8px 12px; border: 1px solid #e0e0e0; text-decoration: none; color: #333; border-radius: 4px; ${ph.pagingVO.pageNo == i ? 'background-color: #2E7D32; color: #fff; border-color: #2E7D32;' : ''}">${i } </a>
                </c:forEach>
                
                <c:if test="${ph.next }">
                    <a href="/brd/list?pageNo=${ph.endPage+1 }&qty=${10 }&type=${ph.pagingVO.type}&keyword=${ph.pagingVO.keyword}" style="display: inline-block; padding: 8px 12px; border: 1px solid #e0e0e0; text-decoration: none; color: #2E7D32; border-radius: 4px; font-weight: bold;"> > </a>
                </c:if>
            </div>
        </div>
    </main>

</body>
</html>