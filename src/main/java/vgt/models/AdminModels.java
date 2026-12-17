package vgt.models;

import java.sql.*;
import java.util.ArrayList;
import pranjal.javaee.Medico.MyLib;

public class AdminModels {

    private String name, address, contact, email, password, confirm, usertype,newpassword;

    public AdminModels() {
    }

    public AdminModels(String name, String address, String contact, String email, String password, String confirm, String usertype) {
        this.name = name;
        this.address = address;
        this.contact = contact;
        this.email = email;
        this.password = password;
        this.confirm = confirm;
        this.usertype = usertype;

    }

    public String getName() {
        return name;
    }

    public void setName(String name) {
        this.name = name;
    }

    public String getAddress() {
        return address;
    }

    public void setAddress(String address) {
        this.address = address;
    }

    public String getContact() {
        return contact;
    }

    public void setContact(String contact) {
        this.contact = contact;
    }

    public String getEmail() {
        return email;
    }

    public void setEmail(String email) {
        this.email = email;
    }

    public String getPassword() {
        return password;
    }

    public void setPassword(String password) {
        this.password = password;
    }

    public String getConfirm() {
        return confirm;
    }

    public void setConfirm(String confirm) {
        this.confirm = confirm;
    }

    public String getUsertype() {
        return usertype;
    }

    public void setUsertype(String usertype) {
        this.usertype = usertype;
    }

    public String getNewpassword() {
        return newpassword;
    }

    public void setNewpassword(String newpassword) {
        this.newpassword = newpassword;
    }
    
    

    public int SaveAdmin() {
        int a = 0;
        try {
            MyLib obj = new MyLib();
            Connection cn = obj.db_connect();

            String sql1 = "insert into admindata values(?,?,?,?)";
            String sql2 = "insert into logindata values(?,?,?)";

            //Create Statement
            PreparedStatement p1 = cn.prepareStatement(sql1);
            PreparedStatement p2 = cn.prepareStatement(sql2);

            //Repalce ? with data
            p1.setString(1, name);
            p1.setString(2, address);
            p1.setLong(3, Long.parseLong(contact));
            p1.setString(4, email);
            p2.setString(1, email);
            p2.setString(2, password);
            p2.setString(3, "admin");

            int aa = p1.executeUpdate();
            int b = p2.executeUpdate();

            if (aa == 1 && b == 1) {
                a = 1;
            }

        } catch (Exception e) {
            System.out.println("Error :" + e);
        }
        return a;
    }

    public static ArrayList<AdminModels> getAdmins() {
        ArrayList<AdminModels> lst = new ArrayList<AdminModels>();
        try {
            MyLib obj = new MyLib();
            Connection cn = obj.db_connect();

            String s1 = "Select * from admindata ";

            PreparedStatement p1 = cn.prepareStatement(s1);

            ResultSet r1 = p1.executeQuery();

            while (r1.next()) {
                AdminModels ab = new AdminModels();
                //String name,contact,address,email;

                ab.setName(r1.getString("admname"));
                ab.setAddress(r1.getString("address"));
                ab.setContact(r1.getString("contact"));
                ab.setEmail(r1.getString("email"));

                lst.add(ab);
            }
        } catch (SQLException e) {
            System.out.println("Error :" + e);
        }
        return lst;
    }

    public static ArrayList<AdminModels> getAdmin(String email) {
        ArrayList<AdminModels> lst = new ArrayList<AdminModels>();
        try {
            MyLib obj = new MyLib();
            Connection cn = obj.db_connect();

            String s1 = "select * from admindata where email=?";

            PreparedStatement p1 = cn.prepareStatement(s1);
            p1.setString(1, email);

            ResultSet r1 = p1.executeQuery();

            while (r1.next()) {
                AdminModels ab = new AdminModels();
                //String name,contact,address,email;

                ab.setName(r1.getString("admname"));
                ab.setAddress(r1.getString("address"));
                ab.setContact(r1.getString("contact"));
                ab.setEmail(r1.getString("email"));

                lst.add(ab);
            }
        } catch (SQLException e) {
            System.out.println("Error :" + e);
        }
        return lst;
    }

    public int updateAdmin() {
        int a = 0;
        try {
            MyLib obj = new MyLib();
            Connection cn = obj.db_connect();

            String s1 = "update admindata set admname=?, address=?, contact=? where email=?";

            PreparedStatement p1 = cn.prepareStatement(s1);
            p1.setString(1, name);
            p1.setString(2, address);
            p1.setString(3, contact);
            p1.setString(4, email);

            a = p1.executeUpdate();
        } 
        catch (SQLException e) 
        {
            System.out.println("updateAdmin : " + e);
        }
        return a;
    }
    
     public int updateAdminPass() {
        int a = 0;
        try {
            MyLib obj = new MyLib();
            Connection cn = obj.db_connect();

            String s1 = "UPDATE logindata SET password=? where email=? AND password=?";

            PreparedStatement p1 = cn.prepareStatement(s1);
            
            p1.setString(1, newpassword);
            p1.setString(2, email);
            p1.setString(3, password);

            a = p1.executeUpdate();
        } 
        catch (SQLException e) 
        {
            System.out.println("updateAdmin : " + e);
        }
        return a;
    }
}
