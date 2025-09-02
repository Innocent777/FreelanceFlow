<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="FreelancePage.aspx.cs" Inherits="FreelanceFlow.FreelancePage" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Freelancer Portal | FreelanceFlow</title>
    <meta name="viewport" content="width=device-width, initial-scale=1.0" />
    <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@400;500;600;700&display=swap" rel="stylesheet" />
    <style type="text/css">
        body { font-family: 'Poppins', sans-serif; background: #e8f5e8; padding: 20px; }
        .container { max-width: 760px; margin: 30px auto; background: white; border-radius: 20px; padding: 20px; }
        .btn-option { background:#1b3a2d; color:white; padding:12px 28px; border:none; border-radius:10px; cursor:pointer; margin:5px; }
        .profile-card { border:1px solid #1b3a2d; padding:20px; margin-top:20px; border-radius:12px; }
        .profile-label { font-weight:bold; width:140px; display:inline-block; }
        .profile-value { display:inline-block; }
        .modal { display:none; position:fixed; left:0; top:0; width:100%; height:100%; background:rgba(0,0,0,0.5); justify-content:center; align-items:center; }
        .modal-content { background:white; padding:30px; border-radius:16px; max-width:500px; width:90%; }
        .form-input { width:100%; padding:10px; margin:5px 0; border:1px solid #ccc; border-radius:8px; }
    </style>
    <script type="text/javascript">
        function showLogin() { document.getElementById('loginModal').style.display = 'flex'; }
        function showRegister() { document.getElementById('registerModal').style.display = 'flex'; }
        function showUpdate() { document.getElementById('updateModal').style.display = 'flex'; }
    </script>
</head>
<body>
    <form id="form1" runat="server">
        <div class="container">
            <h1>Freelancer Portal</h1>

            <!-- Profile Section -->
            <div id="profileSection" runat="server" visible="false">
                <h2>Welcome back, <asp:Label ID="lblName" runat="server" /></h2>
                <div class="profile-card">
                    <div><span class="profile-label">ID:</span> <asp:Label ID="lblID" runat="server" /></div><br/>
                    <div><span class="profile-label">Full Name:</span> <asp:Label ID="lblFullName" runat="server" /></div><br/>
                    <div><span class="profile-label">Surname:</span> <asp:Label ID="lblSurname" runat="server" /></div><br/>
                    <div><span class="profile-label">Qualification:</span> <asp:Label ID="lblQualification" runat="server" /></div><br/>
                    <div><span class="profile-label">Phone:</span> <asp:Label ID="lblContact" runat="server" /></div><br/>
                    <div><span class="profile-label">Email:</span> <asp:Label ID="lblEmail" runat="server" /></div><br/>
                    <div><span class="profile-label">Location:</span> <asp:Label ID="lblPlace" runat="server" /></div><br/>
                    <div><span class="profile-label">School:</span> <asp:Label ID="lblSchool" runat="server" /></div><br/>
                    <div><span class="profile-label">Reference:</span> <asp:Label ID="lblReference" runat="server" /></div><br/>
                    <div><span class="profile-label">Skills:</span> <asp:Label ID="lblSkills" runat="server" /></div><br/>
                    <div><span class="profile-label">About Me:</span> <asp:Label ID="lblDescription" runat="server" /></div>
                </div>
                <asp:Button ID="btnEdit" runat="server" Text="Edit Profile" CssClass="btn-option" OnClientClick="showUpdate(); return false;" />
                <asp:Button ID="btnDelete" runat="server" Text="Delete Profile" CssClass="btn-option" OnClick="btnDelete_Click" />
                <asp:Button ID="btnLogout" runat="server" Text="Logout" CssClass="btn-option" OnClick="btnLogout_Click" />
            </div>

            <!-- Action Buttons -->
            <div id="actionButtons" runat="server" visible="true">
                <asp:Button ID="btnShowLoginModal" runat="server" Text="Login with ID" CssClass="btn-option" OnClientClick="showLogin(); return false;" />
                <asp:Button ID="btnShowRegisterModal" runat="server" Text="Register as Freelancer" CssClass="btn-option" OnClientClick="showRegister(); return false;" />
            </div>
        </div>

        <!-- Login Modal -->
        <div id="loginModal" class="modal">
            <div class="modal-content">
                <h3>Login</h3>
                <asp:TextBox ID="txtLoginId" runat="server" CssClass="form-input" placeholder="FL-1001" />
                <asp:Button ID="btnLogin" runat="server" Text="Login" CssClass="btn-option" OnClick="btnLogin_Click" />
            </div>
        </div>

        <!-- Register Modal -->
        <div id="registerModal" class="modal">
            <div class="modal-content">
                <h3>Register</h3>
                <asp:TextBox ID="txtFreelancerID" runat="server" CssClass="form-input" placeholder="FL-1001" />
                <asp:TextBox ID="txtName" runat="server" CssClass="form-input" placeholder="First Name" />
                <asp:TextBox ID="txtSurname" runat="server" CssClass="form-input" placeholder="Surname" />
                <asp:TextBox ID="txtQualification" runat="server" CssClass="form-input" placeholder="Qualification" />
                <asp:TextBox ID="txtContact" runat="server" CssClass="form-input" placeholder="Phone" />
                <asp:TextBox ID="txtEmail" runat="server" CssClass="form-input" placeholder="Email" />
                <asp:TextBox ID="txtPlace" runat="server" CssClass="form-input" placeholder="Location" />
                <asp:TextBox ID="txtSchool" runat="server" CssClass="form-input" placeholder="School" />
                <asp:TextBox ID="txtReference" runat="server" CssClass="form-input" placeholder="Reference" />
                <asp:TextBox ID="txtSkills" runat="server" CssClass="form-input" placeholder="Skills" />
                <asp:TextBox ID="txtDescription" runat="server" CssClass="form-input" TextMode="MultiLine" Rows="3" placeholder="About you" />
                <asp:Button ID="btnRegister" runat="server" Text="Register" CssClass="btn-option" OnClick="btnRegister_Click" />
            </div>
        </div>

        <!-- Update Modal -->
        <div id="updateModal" class="modal">
            <div class="modal-content">
                <h3>Update Profile</h3>
                <asp:TextBox ID="txtUpdateName" runat="server" CssClass="form-input" placeholder="First Name" />
                <asp:TextBox ID="txtUpdateSurname" runat="server" CssClass="form-input" placeholder="Surname" />
                <asp:TextBox ID="txtUpdateQualification" runat="server" CssClass="form-input" placeholder="Qualification" />
                <asp:TextBox ID="txtUpdateContact" runat="server" CssClass="form-input" placeholder="Phone" />
                <asp:TextBox ID="txtUpdateEmail" runat="server" CssClass="form-input" placeholder="Email" />
                <asp:TextBox ID="txtUpdatePlace" runat="server" CssClass="form-input" placeholder="Location" />
                <asp:TextBox ID="txtUpdateSchool" runat="server" CssClass="form-input" placeholder="School" />
                <asp:TextBox ID="txtUpdateReference" runat="server" CssClass="form-input" placeholder="Reference" />
                <asp:TextBox ID="txtUpdateSkills" runat="server" CssClass="form-input" placeholder="Skills" />
                <asp:TextBox ID="txtUpdateDescription" runat="server" CssClass="form-input" TextMode="MultiLine" Rows="3" placeholder="About you" />
                <asp:Button ID="btnUpdate" runat="server" Text="Update Profile" CssClass="btn-option" OnClick="btnUpdate_Click" />
            </div>
        </div>
    </form>
</body>
</html>