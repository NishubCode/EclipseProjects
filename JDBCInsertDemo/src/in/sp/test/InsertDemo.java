package in.sp.test;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;

public class InsertDemo {

	public static void main(String[]args) throws Exception
	
	{
		String name2 = "Bhwani";
		String email2= "bhwani@gmail.com";
		String Password2 = "Bhwani@@124";
		String gender2 = "Female"; 
		String city2 = "jamui";
		Class.forName("com.mysql.cj.jdbc.Driver");
		
		Connection con = DriverManager.getConnection("jdbc:mysql://localhost:3306/jdbc_db", "root","Nishu@124");
		
		PreparedStatement ps = con.prepareStatement("insert into register values(?,?,?,?,?)");
		ps.setString(1, name2);
		ps.setString(2, email2);
		ps.setString(3, Password2);
		ps.setString(4, gender2);
		ps.setString(5, city2);
		int i = ps.executeUpdate();
		if(i > 0)
		{
			System.out.println("success");
		}
		else {
			System.out.println("fail");
		}
	} 
}
