package controller;

import java.io.IOException;

import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import org.slf4j.Logger;
import org.slf4j.LoggerFactory;

import domain.User;
import service.UserService;
import service.UserServiceImpl;


@WebServlet("/user/*")
public class UserController extends HttpServlet {
	private static final long serialVersionUID = 1L;
    
	// log 객체
	private static final Logger log = LoggerFactory.getLogger(UserController.class);
    
	// service와의 연결 변수
	private UserService usv;
	
	public UserController() {
		usv = new UserServiceImpl();
    }
	
	protected void service(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		
		
		// 한글깨짐 방지 encoding 설정
		request.setCharacterEncoding("utf-8");
		response.setCharacterEncoding("utf-8");
		
		// 응답객체의 형식과 인코딩
		response.setContentType("text/html; charset=UTF-8");
		
		// uri 경로
		String uri = request.getRequestURI();
		// path 추출
		String path = uri.substring(uri.lastIndexOf("/")+1);
		
		log.info(">>> user path {}", path);
		
		// 전송할 페이지
		String destPage = "";
		
		switch(path) {
		
		// 회원가입 페이지
		case "register":
			destPage = "/member/register.jsp";
			rdpForward(request, response, destPage);
			break;
			
		// 회원가입
		case "insert":
			try {
				String id = request.getParameter("id");
				String pw = request.getParameter("pw");
				String email = request.getParameter("email");
				String phone = request.getParameter("phone");
				
				// User 타입 객체로 생성
				User user = new User(id, pw, email, phone);
				
				// userService에 user 인스턴스 전달
				int isOk = usv.insert(user);
				
				log.info(">> user insert >> {}", (isOk > 0) ? "성공":"실패");
				
				destPage = "/";
				response.sendRedirect(destPage);
				
			} catch (Exception e) {
				// TODO: handle exception
				e.printStackTrace();
			}
			break;
			
		// 로그인 페이지
		case "login":
			destPage = "/member/login.jsp";
			rdpForward(request, response, destPage);
			break;
			
		// 로그인
		case "join":
			try {
				String id = request.getParameter("id");
				String pw = request.getParameter("pw");
				
				User loginUser = usv.getUser(new User(id,pw));
				
				log.info(">> loginUser >> {}", loginUser);
				
				if(loginUser != null) {
					
					HttpSession ses = request.getSession();
					ses.setAttribute("ses", loginUser); 
					
					ses.setMaxInactiveInterval(60*60); 
					log.info(">> ses >> {}", ses);
					destPage = "/";  
					response.sendRedirect(destPage);
					
				}else {
					
					destPage = "/?login_msg=notUser";
					response.sendRedirect(destPage);
				}
				
				
			} catch (Exception e) {
				// TODO: handle exception
				e.printStackTrace();
			}
			break;
			
		// 로그아웃
		case "logout":
			try {
				HttpSession ses = request.getSession();
				
				User loginUser = (User)ses.getAttribute("ses");
				int isOk = usv.lastLoginUpdate(loginUser.getId());
				log.info(">> user logout record >> {}", (isOk > 0) ? "성공" : "실패");
				
				ses.removeAttribute("ses");
				
				ses.invalidate();
				
				destPage = "/";
				response.sendRedirect(destPage);
				
			} catch (Exception e) {
				// TODO: handle exception
				e.printStackTrace();
			}
			break;
			
		// 정보변경 페이지
		case "modify":
			destPage = "/member/modify.jsp";
			rdpForward(request, response, destPage);
			break;
			
		// 정보변경
		case "update":
			try {
				String id = request.getParameter("id");
				String pw = request.getParameter("pw");
				String email = request.getParameter("email");
				String phone = request.getParameter("phone");
				
				HttpSession ses = request.getSession();
				User loginUser = (User)ses.getAttribute("ses");
				
				if(pw == null || pw.trim().length()==0) {
					
					pw = loginUser.getPw();
				}
				
				User user = new User();
				user.setId(id);
				user.setPw(pw);
				user.setEmail(email);
				user.setPhone(phone);
				
				int isOk = usv.update(user);
				log.info(">>> update isOk >> {}", (isOk>0)?"성공":"실패");
				
				if(isOk > 0) {
					ses.removeAttribute("ses");
					ses.invalidate();
					
					destPage = "/?update_msg=OK";
					response.sendRedirect(destPage);
				}else {
					request.setAttribute("update_msg", "Fail");
					
					destPage = "/member/modify.jsp";
					rdpForward(request, response, destPage);
				}
			} catch (Exception e) {
				// TODO: handle exception
				e.printStackTrace();
			}
			break;
			
		// 회원탈퇴
		case "remove":
			try {
				HttpSession ses = request.getSession();
				String id = ((User)ses.getAttribute("ses")).getId();
				
				int isOk = usv.delete(id);
				
				if(isOk >0) {
					ses.removeAttribute("ses");
					ses.invalidate();
					destPage= "/?delete_msg=OK";
					response.sendRedirect(destPage);
				}else {
					request.setAttribute("delete_msg", "Fail");
					destPage="/member/modify.jsp";
					rdpForward(request, response, destPage);
				}
			} catch (Exception e) {
				// TODO: handle exception
				e.printStackTrace();
			}
			break;
		}
	}
	
	private void rdpForward(HttpServletRequest request, HttpServletResponse response, String destPage) throws ServletException, IOException {
		// jsp 형태의 응답 데이터
		RequestDispatcher rdp = request.getRequestDispatcher(destPage);
		rdp.forward(request, response);
	}

	protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		// TODO Auto-generated method stub
		service(request, response);
	}

	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		// TODO Auto-generated method stub
		service(request, response);
	}
	
	
}
