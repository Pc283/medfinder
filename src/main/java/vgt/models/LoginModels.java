package vgt.models;

import java.sql.*;
import java.util.ArrayList;
import pranjal.javaee.Medico.MyLib;

public class LoginModels {

    private String email,password,usertype;

    public LoginModels() {
    }


 public LoginModels(String email, String password,String usertype) {
        
        this.email = email;
        this.password = password;
        this.usertype = usertype;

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
    

    public int checkLogin() {

        int a = 0;

        try {

            MyLib obj = new MyLib();
            Connection cn = obj.db_connect();

            String s1="select * from logindata where email=? and password=?";

            PreparedStatement p1 = cn.prepareStatement(s1);

            p1.setString(1, email);
            p1.setString(2, password);

            ResultSet r1 = p1.executeQuery();

            if (r1.next()) {

                usertype = r1.getString("usertype");
                a = 1;
            }

        } catch (Exception e) {

            System.out.println("CheckLogin : " + e);

        }

        return a;
    }

}

