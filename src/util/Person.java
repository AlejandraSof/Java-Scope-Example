package util;
public class Person{
	private String name;
	protected int id;
	public String toString(){return name + ", id = " + id;}
	public String getName(){
		return name;
	}
	//constructor
	public Person(String firstname, String lastname, int id){
		this.id = id;
		String name = firstname + " " + lastname;
		this.name = name;
	}
	public Person(String firstname, String lastname){
		String name = firstname + " " + lastname;
		this.name = name;
	}
	//package-access setter for name
	void setName(String name){
		this.name = name;
	}
	//package-access getter for ID:
	int getID(){
		return id;
	}
}


