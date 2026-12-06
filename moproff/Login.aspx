<%@ Page Title="" Language="C#" MasterPageFile="~/moprofmaster.master" AutoEventWireup="true" CodeBehind="Login.aspx.cs" Inherits="moproff.Login" %>

<asp:Content ID="Content1" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">

<style>
    .login-card {
        transition: 0.3s;
        border-top: 5px solid #2878EB;
    }

    .login-card:hover {
        box-shadow: 0 10px 25px rgba(0, 0, 0, 0.12) !important;
        transform: translateY(-4px);
    }

    .login-icon {
        width: 65px;
        height: 65px;
        border-radius: 50%;
        background-color: #2878EB;
        color: white;
        display: flex;
        align-items: center;
        justify-content: center;
        font-size: 28px;
        margin: 0 auto 20px auto;
    }

    .remember-box {
        background-color: #f8f9fa;
        border-radius: 6px;
        padding: 12px 15px;
        margin-top: 10px;
    }

    .register-btn {
        transition: 0.3s;
    }

    .register-btn:hover {
        transform: translateY(-3px);
        box-shadow: 0 8px 18px rgba(0, 0, 0, 0.15);
    }
</style>

<div class="container-fluid py-5">
    <div class="container py-5">

        <div class="section-title text-center position-relative mb-5">
            <h6 class="d-inline-block position-relative text-secondary text-uppercase pb-2">Login</h6>
            <h1 class="display-4">Access Your Account</h1>
            <p class="text-muted">Login as student or tutor to access your dashboard.</p>
        </div>

        <div class="row justify-content-center">
            <div class="col-lg-6">
                <div class="login-card bg-white rounded shadow-sm p-5">

                    <div class="login-icon">
                        <i class="fa fa-lock"></i>
                    </div>

                    <asp:ValidationSummary ID="ValidationSummary1" runat="server"
                        ForeColor="Red"
                        HeaderText="Please fix the following errors:"
                        CssClass="alert alert-danger" />

                    <div class="form-group">
                        <label>Email Address</label>
                        <asp:TextBox ID="txtEmail" runat="server" CssClass="form-control" placeholder="Enter email"></asp:TextBox>

                        <asp:RequiredFieldValidator ID="rfvEmail" runat="server"
                            ControlToValidate="txtEmail"
                            ErrorMessage="Email is required"
                            ForeColor="Red"
                            Display="Dynamic"></asp:RequiredFieldValidator>

                        <asp:RegularExpressionValidator ID="revEmail" runat="server"
                            ControlToValidate="txtEmail"
                            ErrorMessage="Enter a valid email address"
                            ValidationExpression="^[^@\s]+@[^@\s]+\.[^@\s]+$"
                            ForeColor="Red"
                            Display="Dynamic"></asp:RegularExpressionValidator>
                    </div>

                    <div class="form-group">
                        <label>Password</label>
                        <asp:TextBox ID="txtPassword" runat="server" TextMode="Password" CssClass="form-control" placeholder="Enter password"></asp:TextBox>

                        <asp:RequiredFieldValidator ID="rfvPassword" runat="server"
                            ControlToValidate="txtPassword"
                            ErrorMessage="Password is required"
                            ForeColor="Red"
                            Display="Dynamic"></asp:RequiredFieldValidator>
                    </div>

                    <div class="form-group">
                        <label>Login As</label>
                        <asp:DropDownList ID="ddlRole" runat="server" CssClass="form-control">
                            <asp:ListItem Value="0">-- Select Role --</asp:ListItem>
                            <asp:ListItem Value="Student">Student</asp:ListItem>
                            <asp:ListItem Value="Tutor">Tutor</asp:ListItem>
                            <asp:ListItem Value="Admin">Admin</asp:ListItem>
                        </asp:DropDownList>

                        <asp:RequiredFieldValidator ID="rfvRole" runat="server"
                            ControlToValidate="ddlRole"
                            InitialValue="0"
                            ErrorMessage="Please select a role"
                            ForeColor="Red"
                            Display="Dynamic"></asp:RequiredFieldValidator>
                    </div>

                    <div class="remember-box">
                        <asp:CheckBox ID="chkRememberMe" runat="server"
                            Text=" Remember my login information" />
                        <br />
                        <small class="text-muted">
                            Email and role will be saved for next login. Password is not saved.
                        </small>
                    </div>

                    <asp:Button ID="btnLogin" runat="server"
                        Text="Login"
                        CssClass="btn btn-primary btn-block py-3 mt-4"
                        OnClick="btnLogin_Click" />

                    <br />
                    <asp:Label ID="lblMessage" runat="server" CssClass="d-block text-center font-weight-bold"></asp:Label>

                    <hr />

                    <div class="text-center">
                        <p class="mb-2">Do not have an account?</p>
                        <a href="StudentRegister.aspx" class="btn btn-outline-primary mr-2 register-btn">Student Register</a>
                        <a href="TutorRegister.aspx" class="btn btn-outline-secondary register-btn">Tutor Register</a>
                    </div>

                </div>
            </div>
        </div>

    </div>
</div>

</asp:Content>