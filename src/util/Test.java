package util;
public class Test{
	public static void main(String[] args){
		Person[] people = new Person[]{
			new Person("John", "Doe", 432),
			new Student("Marry", "Smith", 543, 3.45)
		};
		for(Person p: people){
			if(p instanceof Student) {
				Student s = (Student)p;//Scope of s: Lines 10-12 of Test.java
				s.setName(s.getName().toUpperCase());
				System.out.println("Student with name " + p.getName() + ", id = "
						+ p.getID() + ", and GPA " + s.getGrade());
			}else if(p instanceof Person){
				System.out.print("Person with first name: ");
				int i;
				for(i = 0; i < p.getName().length();i++){
					char temp = p.getName().charAt(i);
					if(temp != ' ')
						System.out.print(temp);
					else
						break;
				}
				System.out.print(" and last name: " + p.getName().substring(i+1));
				System.out.println(" has the id = " + p.getID());
			}
		}
		//p's static type is Person,
		// but its dynamic type is either Person
		// (1st it.) or Student (2nd it)
		for(Person p: people)
			System.out.println(p.toString());
		//dynamic binding of toString to its definition in Person or Student
		// which allows polymorphism!
	}
}