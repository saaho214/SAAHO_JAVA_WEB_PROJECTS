package model;

public class Timetable {

	private int id;

	private int classId;

	private String dayName;

	private String lectureTime;

	private String subjectName;

	private String facultyName;

	public Timetable(int id, int classId, String dayName, String lectureTime, String subjectName, String facultyName) {
		super();
		this.id = id;
		this.classId = classId;
		this.dayName = dayName;
		this.lectureTime = lectureTime;
		this.subjectName = subjectName;
		this.facultyName = facultyName;
	}

	public Timetable() {
		super();
	}

	public int getId() {
		return id;
	}

	public void setId(int id) {
		this.id = id;
	}

	public int getClassId() {
		return classId;
	}

	public void setClassId(int classId) {
		this.classId = classId;
	}

	public String getDayName() {
		return dayName;
	}

	public void setDayName(String dayName) {
		this.dayName = dayName;
	}

	public String getLectureTime() {
		return lectureTime;
	}

	public void setLectureTime(String lectureTime) {
		this.lectureTime = lectureTime;
	}

	public String getSubjectName() {
		return subjectName;
	}

	public void setSubjectName(String subjectName) {
		this.subjectName = subjectName;
	}

	public String getFacultyName() {
		return facultyName;
	}

	public void setFacultyName(String facultyName) {
		this.facultyName = facultyName;
	}

	// Generate getters/setters

}