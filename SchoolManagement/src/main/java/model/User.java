package model;

public class User {
	private String name;
	private String email;
	private String password;
	private String role;
	// New Fields
	private Long phone;
	private String dob;
	private String address;


	
	
	// Add this constructor to your model.User class
	public User(String name, String email, String password, String role, long phone, String dob, String address) {
	    this.name = name;
	    this.email = email;
	    this.password = password;
	    this.role = role;
	    this.phone = phone;
	    this.dob = dob;
	    this.address = address;
	}
	
	
	// New Getters and Setters
	public Long getPhone() {
		return phone;
	}

	public User() {
	}

	public String getPassword() {
		return password;
	}

	public void setPassword(String password) {
		this.password = password;
	}

	public void setPhone(Long phone) {
		this.phone = phone;
	}

	public String getDob() {
		return dob;
	}

	public void setDob(String dob) {
		this.dob = dob;
	}

	public String getAddress() {
		return address;
	}

	public void setAddress(String address) {
		this.address = address;
	}


	// Existing Getters/Setters for name, email, role, password...
	public String getName() {
		return name;
	}

	public void setName(String name) {
		this.name = name;
	}

	public String getEmail() {
		return email;
	}

	public void setEmail(String email) {
		this.email = email;
	}

	public String getRole() {
		return role;
	}

	public void setRole(String role) {
		this.role = role;
	}
}