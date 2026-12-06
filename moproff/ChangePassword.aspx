<%@ Page Title="" Language="C#" MasterPageFile="~/moprofmaster.master" AutoEventWireup="true" CodeBehind="ChangePassword.aspx.cs" Inherits="moproff.ChangePassword" %>

<asp:Content ID="Content1" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">

<style>
    .password-card {
        transition: 0.3s;
        border-top: 5px solid #2878EB;
    }

    .password-card:hover {
        transform: translateY(-4px);
        box-shadow: 0 10px 25px rgba(0, 0, 0, 0.12) !important;
    }

    .password-icon {
        width: 70px;
        height: 70px;
        border-radius: 50%;
        background-color: #2878EB;
        color: white;
        display: flex;
        align-items: center;
        justify-content: center;
        font-size: 30px;
        margin: 0 auto 20px auto;
    }
</style>

<div class="container-fluid py-5">
    <div class="container py-5">

        <div class="section-title text-center position-relative mb-5">
            <h6 class="d-inline-block position-relative text-secondary text-uppercase pb-2">Security</h6>
            <h1 class="display-4">Change Password</h1>
            <p class="text-muted">Tutors can update their account password securely.</p>
        </div>

        <div class="row justify-content-center">
            <div class="col-lg-7">
                <div class="password-card bg-white rounded shadow-sm p-5">

                    <div class="password-icon">
                        <i class="fa fa-key"></i>
                    </div>

                    <asp:ValidationSummary ID="ValidationSummary1" runat="server"
                        ForeColor="Red"
                        HeaderText="Please fix the following errors:"
                        CssClass="alert alert-danger" />

                    <div class="form-group">
                        <label>Current Password</label>
                        <asp:TextBox ID="txtCurrentPassword" runat="server"
                            TextMode="Password"
                            CssClass="form-control"
                            placeholder="Enter current password"></asp:TextBox>

                        <asp:RequiredFieldValidator ID="rfvCurrentPassword" runat="server"
                            ControlToValidate="txtCurrentPassword"
                            ErrorMessage="Current password is required"
                            ForeColor="Red"
                            Display="Dynamic"></asp:RequiredFieldValidator>
                    </div>

                    <div class="form-group">
                        <label>New Password</label>
                        <asp:TextBox ID="txtNewPassword" runat="server"
                            TextMode="Password"
                            CssClass="form-control"
                            placeholder="Enter new password"></asp:TextBox>

                        <asp:RequiredFieldValidator ID="rfvNewPassword" runat="server"
                            ControlToValidate="txtNewPassword"
                            ErrorMessage="New password is required"
                            ForeColor="Red"
                            Display="Dynamic"></asp:RequiredFieldValidator>

                        <asp:RegularExpressionValidator ID="revNewPassword" runat="server"
                            ControlToValidate="txtNewPassword"
                            ErrorMessage="Password must be at least 6 characters"
                            ValidationExpression="^.{6,}$"
                            ForeColor="Red"
                            Display="Dynamic"></asp:RegularExpressionValidator>
                    </div>

                    <div class="form-group">
                        <label>Confirm New Password</label>
                        <asp:TextBox ID="txtConfirmPassword" runat="server"
                            TextMode="Password"
                            CssClass="form-control"
                            placeholder="Confirm new password"></asp:TextBox>

                        <asp:RequiredFieldValidator ID="rfvConfirmPassword" runat="server"
                            ControlToValidate="txtConfirmPassword"
                            ErrorMessage="Confirm password is required"
                            ForeColor="Red"
                            Display="Dynamic"></asp:RequiredFieldValidator>

                        <asp:CompareValidator ID="cvPassword" runat="server"
                            ControlToValidate="txtConfirmPassword"
                            ControlToCompare="txtNewPassword"
                            ErrorMessage="New password and confirm password must match"
                            ForeColor="Red"
                            Display="Dynamic"></asp:CompareValidator>
                    </div>

                    <asp:Button ID="btnChangePassword" runat="server"
                        Text="Change Password"
                        CssClass="btn btn-primary btn-block py-3 mt-4"
                        OnClick="btnChangePassword_Click" />

                    <a href="TutorDashboard.aspx" class="btn btn-secondary btn-block py-3 mt-3">
                        Back to Tutor Dashboard
                    </a>

                    <br />
                    <asp:Label ID="lblMessage" runat="server" CssClass="d-block text-center font-weight-bold"></asp:Label>

                </div>
            </div>
        </div>

    </div>
</div>

</asp:Content>