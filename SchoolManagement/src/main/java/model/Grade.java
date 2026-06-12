package model;

public class Grade {
	private int id;
	private String email;
	private String subjectName;
	private int marks;
	private String semester;

	public Grade() {
	}

	public Grade(String email, String subjectName, int marks, String semester) {
		this.email = email;
		this.subjectName = subjectName;
		this.marks = marks;
		this.semester = semester;
	}

	// Getters and Setters
	public int getId() {
		return id;
	}

	public void setId(int id) {
		this.id = id;
	}

	public String getEmail() {
		return email;
	}

	public void setEmail(String email) {
		this.email = email;
	}

	public String getSubjectName() {
		return subjectName;
	}

	public void setSubjectName(String subjectName) {
		this.subjectName = subjectName;
	}

	public int getMarks() {
		return marks;
	}

	public void setMarks(int marks) {
		this.marks = marks;
	}

	public String getSemester() {
		return semester;
	}

	public void setSemester(String semester) {
		this.semester = semester;
	}
}