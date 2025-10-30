package com.login;

	import java.sql.Connection;
	import java.sql.PreparedStatement;
	import java.sql.ResultSet;

	import com.login.dbconfig.DbConnect;

	public class LoginDao 
	{
		String q="SELECT *FROM STUD WHERE UNAME=? AND PASS=?";
		public boolean check(String uname,String pass)
		{
			try
			{
				Connection con=DbConnect.getConnect();
				PreparedStatement st=con.prepareStatement(q);
				st.setString(1,uname);
				st.setString(2,pass);
				ResultSet rs=st.executeQuery();
				if(rs.next())
				{
					return true;
				}
			}
			catch(Exception ee)
			{
				ee.printStackTrace();
			}
			return false;
		}

	}
