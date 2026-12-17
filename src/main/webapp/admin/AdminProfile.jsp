<%@page import="pranjal.javaee.Medico.MyLib"%>
<%@include file="b1.jsp"%>

<style>
    .form-control {
        border-radius: 12px;
        padding: 10px 12px;
    }

    .card {
        border-radius: 24px;
    }
</style>

<div class="container mt-4">

    <div class="row justify-content-center">
        <div class="col-md-6">

            <div class="card shadow border-0 rounded-5">

                <div class="card-header bg-primary text-white text-center rounded-top-5 d-flex align-items-center justify-content-center"
                     style="min-height: 80px;">
                    <h2 class="mb-0 fw-semibold">Profile</h2>
                </div>

                <div class="card-body p-4">

                    <%                        MyLib obj = new MyLib();
                        Connection cn = obj.db_connect();

                        String s1 = "select * from admindata where email=?";

                        PreparedStatement p1 = cn.prepareStatement(s1);

                        p1.setString(1, e1);

                        ResultSet r1 = p1.executeQuery();

                        if (r1.next()) {

                            String name, contact, address, email;

                            name = r1.getString("admname");
                            contact = r1.getString("contact");
                            address = r1.getString("address");
                            email = r1.getString("email");
                    %>

                    <form method="post" action="AdminProfile1.jsp" onsubmit="return validateForm()">

                        <div class="mb-3">
                            <label class="form-label">Name</label>
                            <input type="text" name="name" id="txt1"
                                   class="form-control"
                                   value="<%= name%>" />
                        </div>

                        <div class="mb-3">
                            <label class="form-label">Contact</label>
                            <input type="text" name="contact" id="txt2"
                                   class="form-control"
                                   value="<%= contact%>" />
                        </div>

                        <div class="mb-3">
                            <label class="form-label">Address</label>
                            <input type="text" name="address" id="txt3"
                                   class="form-control"
                                   value="<%= address%>" />
                        </div>

                        <div class="mb-3">
                            <label class="form-label">Email</label>
                            <div class="form-control bg-light">
                                <%=email%>
                            </div>
                            <input type="hidden"
                                   name="email"
                                   value="<%=email%>" />
                        </div>

                        <button type="submit" class="btn btn-success w-100">
                            Save Changes
                        </button>

                    </form>

                    <%
                    } else {
                    %>

                    <div class="alert alert-danger text-center">
                        Unable to find data
                    </div>

                    <%
                        }
                    %>

                </div>
            </div>

        </div>
    </div>

</div>

<script>
    function validateForm()
    {
        let name = document.getElementById("txt1").value.trim();
        let address = document.getElementById("txt3").value.trim();
        let contact = document.getElementById("txt2").value.trim();
        let contactPattern = /^[6-9][0-9]{9}$/;

        if (name === "")
        {
            alert("Enter Name");
            document.getElementById("txt1").focus();
            return false;
        }

        if (check_alpha(name) === false) {
            alert("Enter only Alaphabets");
            document.getElementById("txt1").select();
            return false;
        }

        if (address === "")
        {
            alert("Enter Address");
            document.getElementById("txt3").focus();
            return false;
        }

        if (!contactPattern.test(contact))
        {
            alert("Enter Valid 10 Digit Contact Number");
            document.getElementById("txt2").focus();
            return false;
        }

        function check_alpha(str) {
            let pat = /^[a-z A-Z]*$/;
            return pat.test(str);
        }

        return true;
    }
</script>

<%@include file="b2.jsp"%>