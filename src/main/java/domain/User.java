package domain;

import lombok.AllArgsConstructor;
import lombok.Getter;
import lombok.NoArgsConstructor;
import lombok.Setter;
import lombok.ToString;

@Getter
@Setter
@ToString
@AllArgsConstructor
@NoArgsConstructor

// 유저 정보 클래스
public class User {
	private String id;
	private String pw;
	private String email;
	private String phone;
	private String regdate;
	private String moddate;
	private String lastlogin;
	
	// 로그인용 생성자
	public User(String id, String pw) {
		this.id = id;
		this.pw = pw;
	}
	
	// 회원가입용 생성자
	public User(String id, String pw, String email, String phone) {
		this.id = id;
		this.pw = pw;
		this.email = email;
		this.phone = phone;
	}
}
