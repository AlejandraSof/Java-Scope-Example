package main;
import util.Student;
public class Main {
    public static void main(String[] args){
        Student s = new Student("Ann",
                "Doe", 12345, 3.2);
        System.out.println(s.getGrade());
    }
}

