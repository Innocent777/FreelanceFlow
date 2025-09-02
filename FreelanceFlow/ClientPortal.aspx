<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="ClientPortal.aspx.cs" Inherits="FreelanceFlow.ClientPortal" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>FreelanceFlow Portal</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet" />
    <style>
        body {
            background: #f4f6f9;
            font-family: 'Segoe UI', sans-serif;
        }
        .auth-card {
            max-width: 500px;
            margin: auto;
            margin-top: 70px;
            padding: 30px;
            background: #fff;
            border-radius: 12px;
            box-shadow: 0px 4px 15px rgba(0,0,0,0.1);
        }
        .form-control {
            border-radius: 8px;
            padding: 10px;
        }
        .btn-primary {
            background-color: #0d6efd;
            border: none;
            border-radius: 8px;
            padding: 10px;
            font-weight: 600;
        }
        .btn-primary:hover {
            background-color: #0b5ed7;
        }
        .error {
            color: red;
            font-size: 13px;
        }
        .message {
            font-weight: 600;
            margin-top: 10px;
        }
    </style>
</head>
<body>
    <form id="form1" runat="server">
        <div class="auth-card">
            <h3 class="text-center fw-bold mb-4">FreelanceFlow Portal</h3>

            <!-- Tabs -->
            <ul class="nav nav-tabs mb-3" id="portalTabs" role="tablist">
                <li class="nav-item" role="presentation">
                    <button class="nav-link active" id="register-tab" data-bs-toggle="tab" data-bs-target="#register" type="button" role="tab">Register</button>
                </li>
                <li class="nav-item" role="presentation">
                    <button class="nav-link" id="login-tab" data-bs-toggle="tab" data-bs-target="#login" type="button" role="tab">Login</button>
                </li>
            </ul>

            <div class="tab-content" id="portalTabsContent">
                <!-- Register Tab -->
                <div class="tab-pane fade show active" id="register" role="tabpanel">

                    <div class="mb-2">
                        <asp:TextBox ID="txtName" CssClass="form-control" placeholder="First Name" runat="server"></asp:TextBox>
                        <asp:RequiredFieldValidator ControlToValidate="txtName" ErrorMessage="Name is required" CssClass="error" runat="server" />
                    </div>

                    <div class="mb-2">
                        <asp:TextBox ID="txtSurname" CssClass="form-control" placeholder="Surname" runat="server"></asp:TextBox>
                        <asp:RequiredFieldValidator ControlToValidate="txtSurname" ErrorMessage="Surname is required" CssClass="error" runat="server" />
                    </div>

                    <div class="mb-2">
                        <asp:TextBox ID="txtEmail" CssClass="form-control" placeholder="Email" runat="server"></asp:TextBox>
                        <asp:RequiredFieldValidator ControlToValidate="txtEmail" ErrorMessage="Email is required" CssClass="error" runat="server" />
                        <asp:RegularExpressionValidator ControlToValidate="txtEmail" ErrorMessage="Invalid Email format" CssClass="error"
                            ValidationExpression="^[^@\s]+@[^@\s]+\.[^@\s]+$" runat="server" />
                    </div>

                    <div class="mb-2">
                        <asp:TextBox ID="txtContact" CssClass="form-control" placeholder="Contact Number" runat="server"></asp:TextBox>
                        <asp:RequiredFieldValidator ControlToValidate="txtContact" ErrorMessage="Contact is required" CssClass="error" runat="server" />
                        <asp:RegularExpressionValidator ControlToValidate="txtContact" ErrorMessage="Invalid Contact Number" CssClass="error"
                            ValidationExpression="^[0-9]{10,15}$" runat="server" />
                    </div>

                    <div class="mb-2">
                        <asp:TextBox ID="txtCompany" CssClass="form-control" placeholder="Company" runat="server"></asp:TextBox>
                        <asp:RequiredFieldValidator ControlToValidate="txtCompany" ErrorMessage="Company is required" CssClass="error" runat="server" />
                    </div>

                    <div class="mb-2">
                        <asp:TextBox ID="txtPassword" CssClass="form-control" TextMode="Password" placeholder="Password" runat="server"></asp:TextBox>
                        <asp:RequiredFieldValidator ControlToValidate="txtPassword" ErrorMessage="Password is required" CssClass="error" runat="server" />
                        <asp:RegularExpressionValidator ControlToValidate="txtPassword" ErrorMessage="Password must be 6+ chars with letters & numbers" CssClass="error"
                            ValidationExpression="^(?=.*[A-Za-z])(?=.*\d)[A-Za-z\d]{6,}$" runat="server" />
                    </div>

                    <asp:Button ID="btnRegister" CssClass="btn btn-primary w-100" Text="Register" runat="server" OnClick="btnRegister_Click" />

                    <div class="message">
                        <asp:Label ID="lblRegisterMessage" runat="server"></asp:Label>
                    </div>
                </div>

                <!-- Login Tab -->
                <div class="tab-pane fade" id="login" role="tabpanel">
                    <div class="mb-2">
                        <asp:TextBox ID="txtLoginEmail" CssClass="form-control" placeholder="Email" runat="server"></asp:TextBox>
                        <asp:RequiredFieldValidator ControlToValidate="txtLoginEmail" ErrorMessage="Email is required" CssClass="error" runat="server" />
                    </div>
                    <div class="mb-2">
                        <asp:TextBox ID="txtLoginPassword" CssClass="form-control" TextMode="Password" placeholder="Password" runat="server"></asp:TextBox>
                        <asp:RequiredFieldValidator ControlToValidate="txtLoginPassword" ErrorMessage="Password is required" CssClass="error" runat="server" />
                    </div>

                    <asp:Button ID="btnLogin" CssClass="btn btn-primary w-100" Text="Login" runat="server" OnClick="btnLogin_Click" />

                    <div class="message">
                        <asp:Label ID="lblLoginMessage" runat="server"></asp:Label>
                    </div>
                </div>
            </div>
        </div>
    </form>

    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
