package model;

public class Class {

	private int id;
	private String className;
	private String sectionName;
	private String academicYear;
	private String classTeacher;

	public Class() {
	}

	public Class(String className, String sectionName, String academicYear, String classTeacher) {
		this.className = className;
		this.sectionName = sectionName;
		this.academicYear = academicYear;
		this.classTeacher = classTeacher;
	}

	public int getId() {
		return id;
	}

	public void setId(int id) {
		this.id = id;
	}

	public String getClassName() {
		return className;
	}

	public void setClassName(String className) {
		this.className = className;
	}

	public String getSectionName() {
		return sectionName;
	}

	public void setSectionName(String sectionName) {
		this.sectionName = sectionName;
	}

	public String getAcademicYear() {
		return academicYear;
	}

	public void setAcademicYear(String academicYear) {
		this.academicYear = academicYear;
	}

	public String getClassTeacher() {
		return classTeacher;
	}

	public void setClassTeacher(String classTeacher) {
		this.classTeacher = classTeacher;
	}
}