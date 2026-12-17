package vgt.models;

import java.sql.*;
import java.util.ArrayList;
import pranjal.javaee.Medico.MyLib;

public class MedicineModels {

    private String medicineid,medname, medtype,company,medlno,details,unitprice,email;

    public MedicineModels() {
    }

    public MedicineModels(String medicineid, String medname, String  medtype, String company, String medlno, String details, String unitprice, String email) {
        
        this.medicineid=medicineid;
        this.medname=medname;
        this.medtype=medtype;
        this.company=company;
        this.medlno=medlno;
        this.details=details;
        this.unitprice=unitprice;
        this.email=email;

    }

    public String getMedicineid() {
        return medicineid;
    }

    public void setMedicineid(String medicineid) {
        this.medicineid = medicineid;
    }

    public String getMedname() {
        return medname;
    }

    public void setMedname(String medname) {
        this.medname = medname;
    }

    public String getMedtype() {
        return medtype;
    }

    public void setMedtype(String medtype) {
        this.medtype = medtype;
    }

    public String getCompany() {
        return company;
    }

    public void setCompany(String company) {
        this.company = company;
    }

    public String getMedlno() {
        return medlno;
    }

    public void setMedlno(String medlno) {
        this.medlno = medlno;
    }

    public String getDetails() {
        return details;
    }

    public void setDetails(String details) {
        this.details = details;
    }

    public String getUnitprice() {
        return unitprice;
    }

    public void setUnitprice(String unitprice) {
        this.unitprice = unitprice;
    }

    public String getEmail() {
        return email;
    }

    public void setEmail(String email) {
        this.email = email;
    }

    

    public int SaveMedicine() {
        int a = 0;
        try 
        {
            MyLib obj = new MyLib();
            Connection cn = obj.db_connect();

            String sql1 = "insert into medicine_data values(?,?,?,?,?,?,?,?)";
    

            //Create Statement
            PreparedStatement p1 = cn.prepareStatement(sql1);
            

            //Repalce ? with data
            p1.setInt(1, 0);
            p1.setString(2, medname);
            p1.setString(3, medtype);
            p1.setString(4, company);
            p1.setString(5, medlno);
            p1.setString(6, details);
            p1.setString(7, unitprice);
            p1.setString(8,email);
           

            int aa = p1.executeUpdate();
            

            if (aa == 1 ) {
                a = 1;
            }

        } catch (Exception e) {
            System.out.println("Error :" + e);
        }
        return a;
    }

    public static ArrayList<MedicineModels> getMedicine(String email) {
        ArrayList<MedicineModels> lst = new ArrayList<MedicineModels>();
        try {
            MyLib obj = new MyLib();
            Connection cn = obj.db_connect();

            String s1 = "Select * from medicine_data where email_of_medical=?";

            PreparedStatement p1 = cn.prepareStatement(s1);
            p1.setString(1,email);

            ResultSet r1 = p1.executeQuery();

            while (r1.next()) {
                MedicineModels ab = new MedicineModels();
                //String name,contact,address,email;

                ab.setMedicineid(r1.getString("medicine_id"));
                ab.setMedname(r1.getString("med_name"));
                ab.setMedtype(r1.getString("med_type"));
                ab.setCompany(r1.getString("company"));
                ab.setMedlno(r1.getString("med_lno"));
                ab.setDetails(r1.getString("details"));
                ab.setUnitprice(r1.getString("unit_price"));
                ab.setEmail(r1.getString("email_of_medical"));
                lst.add(ab);
            }
        } catch (SQLException e) {
            System.out.println("Error :" + e);
        }
        return lst;
    }
    
    public int updateMedicine()
    {
        int a=0;
        try
        {
            MyLib obj=new MyLib();
            Connection cn=obj.db_connect();

            String s1="update medicine_data set med_name=?, med_type=?, company=?, med_lno=?, details=?, unit_price=? where medicine_id=?";

            PreparedStatement p1=cn.prepareStatement(s1);

            p1.setString(1,medname);
            p1.setString(2,medtype);
            p1.setString(3,company);
            p1.setString(4,medlno);
            p1.setString(5,details);
            p1.setString(6,unitprice);
            p1.setString(7,medicineid);

            a=p1.executeUpdate();
        }
        catch(SQLException e)
        {
            System.out.println("updateMedicine : "+e);
        }
        return a;
    }
    
     public int deleteMedicine()
    {
        int a=0;
        try
        {
            MyLib obj=new MyLib();
            Connection cn=obj.db_connect();

            String s1 = "delete from medicine_data where medicine_id=?";

            PreparedStatement p1=cn.prepareStatement(s1);

            p1.setString(1, medicineid);

            a=p1.executeUpdate();
        }
        catch(SQLException e)
        {
            System.out.println("deleteMedicine : "+e);
        }
        return a;
    }
     
    
     

    private void setName(String string) {
        throw new UnsupportedOperationException("Not supported yet."); // Generated from nbfs://nbhost/SystemFileSystem/Templates/Classes/Code/GeneratedMethodBody
    }
}
