package util;
public class Student extends Person{
	private Grade grade;
	public String toString(){return super.toString() + ", GPA " + grade;}
	public String getGrade(){
		return grade.toString();
	}
	//constructor
	public Student(String firstname, String lastname, int id, double gpa){
		super(firstname, lastname);
		this.id = id;
		this.grade = new Grade(gpa);
	}
	//package-access setter for name
	void setGrade(double gpa){
		this.grade = new Grade(gpa);
	}
	private class Grade{//Inner class, Scope: all lines of Student.java
		private double gpa;
		public Grade(double gpa){
			this.gpa = gpa;
		}
		@Override
		public String toString(){
			if(gpa == 4) return "A";
			else if (gpa >= 3.66)	return "A-";
			else if (gpa >= 3.33)	return "B+";
			else if (gpa >= 3)	return "B";
			else if (gpa >= 2.66)	return "B-";
			else if (gpa >= 2.33)	return "C+";
			else if (gpa >= 2)	return "C";
			else if (gpa >= 1)	return "D";
			else
				return "F";
		}
	}
}