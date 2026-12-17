package vgt.models;

import java.sql.*;
import java.util.ArrayList;
import pranjal.javaee.Medico.MyLib;

public class MedicalModels {

    private String storename, ownername, licenseno, address, contact, email, password, confirm, usertype, newpassword,medname,company,unitprice;

    public MedicalModels() {
    }

    public MedicalModels(String storename, String ownername, String licenseno, String address, String contact, String email, String password, String confirm, String usertype) {
        this.storename = storename;
        this.ownername = ownername;
        this.licenseno = licenseno;
        this.address = address;
        this.contact = contact;
        this.email = email;
        this.password = password;
        this.confirm = confirm;
        this.usertype = usertype;

    }

    public String getStorename() {
        return storename;
    }

    public void setStorename(String storename) {
        this.storename = storename;
    }

    public String getOwnername() {
        return ownername;
    }

    public void setOwnername(String ownername) {
        this.ownername = ownername;
    }

    public String getLicenseno() {
        return licenseno;
    }

    public void setLicenseno(String licenseno) {
        this.licenseno = licenseno;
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

    public String getMedname() {
        return medname;
    }

    public void setMedname(String medname) {
        this.medname = medname;
    }

    public String getCompany() {
        return company;
    }

    public void setCompany(String company) {
        this.company = company;
    }

    public String getUnitprice() {
        return unitprice;
    }

    public void setUnitprice(String unitprice) {
        this.unitprice = unitprice;
    }
    
    

    public int SaveMedical() {
        int a = 0;
        try {
            MyLib obj = new MyLib();
            Connection cn = obj.db_connect();

            String sql1 = "insert into medicaldata values(?,?,?,?,?,?)";
            String sql2 = "insert into logindata values(?,?,?)";

            //Create Statement
            PreparedStatement p1 = cn.prepareStatement(sql1);
            PreparedStatement p2 = cn.prepareStatement(sql2);

            //Repalce ? with data
            p1.setString(1, storename);
            p1.setString(2, ownername);
            p1.setString(3, licenseno);
            p1.setString(4, address);
            p1.setLong(5, Long.parseLong(contact));
            p1.setString(6, email);
            p2.setString(1, email);
            p2.setString(2, password);
            p2.setString(3, "medical");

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

    public static ArrayList<MedicalModels> getMedicals() {
        ArrayList<MedicalModels> lst = new ArrayList<MedicalModels>();
        try {
            MyLib obj = new MyLib();
            Connection cn = obj.db_connect();

            String s1 = "Select * from medicaldata ";

            PreparedStatement p1 = cn.prepareStatement(s1);

            ResultSet r1 = p1.executeQuery();

            while (r1.next()) {
                MedicalModels ab = new MedicalModels();
                //String name,contact,address,email;

                ab.setStorename(r1.getString("store_name"));
                ab.setOwnername(r1.getString("owner_name"));
                ab.setLicenseno(r1.getString("license_no"));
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

    public int updateMedical() {
        int a = 0;
        try {
            MyLib obj = new MyLib();
            Connection cn = obj.db_connect();

            String s1 = "update medicaldata set store_name=?, owner_name=? , license_no=? , address=? ,contact=? where email=?";
            String s2 = "update logindata set password=? where email=?";
            //Create Statement

            PreparedStatement p1 = cn.prepareStatement(s1);
            PreparedStatement p2 = cn.prepareStatement(s2);

            //Repalce ? with data
            p1.setString(6, email);
            p1.setString(1, storename);
            p1.setString(2, ownername);
            p1.setString(3, licenseno);
            p1.setString(4, address);
            p1.setString(5, contact);
            p2.setString(1, password);
            p2.setString(2, email);

            int aa = p1.executeUpdate();
            int b = p2.executeUpdate();

            if (aa == 1 && b == 1) {
                a = 1;
            }

        } catch (SQLException e) {
            System.out.println("updateMedical : " + e);
        }
        return a;
    }

    public int deleteMedical() {
        int a = 0;
        try {
            MyLib obj = new MyLib();
            Connection cn = obj.db_connect();

            String s1 = "delete from medicaldata where email=?";
            String s2 = "delete from logindata where email=?";

            //Create Statement
            PreparedStatement p1 = cn.prepareStatement(s1);
            PreparedStatement p2 = cn.prepareStatement(s2);

            //Repalce ? with data
            p1.setString(1, email);
            p2.setString(1, email);

            int aa = p1.executeUpdate();
            int b = p2.executeUpdate();

            if (aa == 1 && b == 1) {
                a = 1;
            }

        } catch (SQLException e) {
            System.out.println("deleteMedical : " + e);
        }
        return a;
    }

    public int updateMedicalPass() {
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
        } catch (SQLException e) {
            System.out.println("updateMedicalPass : " + e);
        }
        return a;
    }

    public static ArrayList<MedicalModels> getHome(String email) {
        ArrayList<MedicalModels> lst = new ArrayList<MedicalModels>();
        try {
            MyLib obj = new MyLib();
            Connection cn = obj.db_connect();

            String s1 = "select * from medicaldata where email=?";

            PreparedStatement p1 = cn.prepareStatement(s1);

            p1.setString(1, email);
           
            ResultSet r1 = p1.executeQuery();
            while (r1.next()) {
                MedicalModels ab = new MedicalModels();

                ab.setStorename(r1.getString("store_name"));
                ab.setOwnername(r1.getString("owner_name"));
                ab.setLicenseno(r1.getString("license_no"));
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
    
    public static ArrayList<MedicalModels> getMedicineDetails(String med) {
    ArrayList<MedicalModels> lst = new ArrayList<>();

    try {
        MyLib obj = new MyLib();
        Connection cn = obj.db_connect();

        String sql = "select * from medicine_medical_vw where med_name=?";

        PreparedStatement p1 = cn.prepareStatement(sql);
        p1.setString(1, med);

        ResultSet r1 = p1.executeQuery();

        while(r1.next()) {
            MedicalModels m = new MedicalModels();

            m.setStorename(r1.getString("store_name"));
            m.setAddress(r1.getString("address"));
            m.setContact(r1.getString("contact"));
            m.setEmail(r1.getString("email_of_medical"));

            // add these new properties first
            m.setMedname(r1.getString("med_name"));
            m.setCompany(r1.getString("company"));
            m.setUnitprice(r1.getString("unit_price"));

            lst.add(m);
        }

    } catch(Exception e) {
        System.out.println("getMedicineDetails : " + e);
    }

    return lst;
}
    public static ArrayList<MedicalModels> searchMedicine(String medname)
{
    ArrayList<MedicalModels> lst = new ArrayList<>();

    try
    {
        MyLib obj = new MyLib();
        Connection cn = obj.db_connect();

        String sql = "select med_name, min(company) as company from medicine_medical_vw "
           + "where med_name LIKE ? group by med_name order by med_name limit 15";

        PreparedStatement p1 = cn.prepareStatement(sql);
        p1.setString(1, "%" + medname + "%");

        ResultSet r1 = p1.executeQuery();

        while(r1.next())
        {
            MedicalModels m = new MedicalModels();

            m.setMedname(r1.getString("med_name"));
            m.setCompany(r1.getString("company"));

            lst.add(m);
        }
    }
    catch(Exception e)
    {
        System.out.println("searchMedicine : " + e);
    }

    return lst;
}
    
    public static ArrayList<MedicalModels> Index(String medname)
           
{
    ArrayList<MedicalModels> lst = new ArrayList<MedicalModels>();

    try
    {
        MyLib obj = new MyLib();
        Connection cn = obj.db_connect();

        String sql = "select * from medicine_medical_vw where med_name LIKE ?";

        PreparedStatement p1 = cn.prepareStatement(sql);
        p1.setString(1, "%" + medname + "%");

        ResultSet r1 = p1.executeQuery();

        while(r1.next())
        {
            MedicalModels m = new MedicalModels();

            m.setMedname(r1.getString("med_name"));
            m.setCompany(r1.getString("company"));
            m.setUnitprice(r1.getString("unit_price"));
            m.setStorename(r1.getString("store_name"));
            m.setAddress(r1.getString("address"));
            m.setContact(r1.getString("contact"));
            m.setEmail(r1.getString("email_of_medical"));

            lst.add(m);
        }
    }
    catch(Exception e)
    {
        System.out.println(e);
    }

    return lst;
}

    private void setName(String string) {
        throw new UnsupportedOperationException("Not supported yet."); // Generated from nbfs://nbhost/SystemFileSystem/Templates/Classes/Code/GeneratedMethodBody
    }
}
