<%@ Page Title="" Language="C#" MasterPageFile="~/moprofmaster.master" AutoEventWireup="true" CodeBehind="StudentRegister.aspx.cs" Inherits="moproff.StudentRegister" %>

<asp:Content ID="Content1" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">

<style>
    .student-register-card {
        transition: 0.3s;
        border-top: 5px solid #2878EB;
    }

    .student-register-card:hover {
        box-shadow: 0 10px 25px rgba(0, 0, 0, 0.12) !important;
    }

    .student-icon {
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

    .small-heading {
        font-weight: 600;
        color: #2878EB;
        margin-top: 25px;
        margin-bottom: 15px;
        border-bottom: 1px solid #ddd;
        padding-bottom: 8px;
    }
</style>

<div class="container-fluid py-5">
    <div class="container py-5">

        <div class="section-title text-center position-relative mb-5">
            <h6 class="d-inline-block position-relative text-secondary text-uppercase pb-2">Student Registration</h6>
            <h1 class="display-4">Create Student Account</h1>
            <p class="text-muted">Students can register and upload their academic result for tutor review.</p>
        </div>

        <div class="row justify-content-center">
            <div class="col-lg-9">
                <div class="student-register-card bg-white rounded shadow-sm p-5">

                    <div class="student-icon">
                        <i class="fa fa-user-graduate"></i>
                    </div>

                    <asp:ValidationSummary ID="ValidationSummary1" runat="server"
                        ForeColor="Red"
                        HeaderText="Please fix the following errors:"
                        CssClass="alert alert-danger" />

                    <h5 class="small-heading">Personal Information</h5>

                    <div class="form-group">
                        <label>Full Name</label>
                        <asp:TextBox ID="txtFullName" runat="server" CssClass="form-control" placeholder="Enter full name"></asp:TextBox>

                        <asp:RequiredFieldValidator ID="rfvFullName" runat="server"
                            ControlToValidate="txtFullName"
                            ErrorMessage="Full name is required"
                            ForeColor="Red"
                            Display="Dynamic"></asp:RequiredFieldValidator>
                    </div>

                    <div class="row">
                        <div class="col-md-6">
                            <div class="form-group">
                                <label>Email Address</label>
                                <asp:TextBox ID="txtEmail" runat="server" CssClass="form-control" placeholder="Enter email address"></asp:TextBox>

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
                        </div>

                        <div class="col-md-6">
                            <div class="form-group">
                                <label>Phone Number</label>
                                <asp:TextBox ID="txtPhone" runat="server" CssClass="form-control" placeholder="Example: 57998822"></asp:TextBox>

                                <asp:RequiredFieldValidator ID="rfvPhone" runat="server"
                                    ControlToValidate="txtPhone"
                                    ErrorMessage="Phone number is required"
                                    ForeColor="Red"
                                    Display="Dynamic"></asp:RequiredFieldValidator>

                                <asp:RegularExpressionValidator ID="revPhone" runat="server"
                                    ControlToValidate="txtPhone"
                                    ErrorMessage="Phone must contain only 7 or 8 digits"
                                    ValidationExpression="^[0-9]{7,8}$"
                                    ForeColor="Red"
                                    Display="Dynamic"></asp:RegularExpressionValidator>
                            </div>
                        </div>
                    </div>

                    <h5 class="small-heading">Account Security</h5>

                    <div class="row">
                        <div class="col-md-6">
                            <div class="form-group">
                                <label>Password</label>
                                <asp:TextBox ID="txtPassword" runat="server" TextMode="Password" CssClass="form-control" placeholder="Enter password"></asp:TextBox>

                                <asp:RequiredFieldValidator ID="rfvPassword" runat="server"
                                    ControlToValidate="txtPassword"
                                    ErrorMessage="Password is required"
                                    ForeColor="Red"
                                    Display="Dynamic"></asp:RequiredFieldValidator>
                            </div>
                        </div>

                        <div class="col-md-6">
                            <div class="form-group">
                                <label>Confirm Password</label>
                                <asp:TextBox ID="txtConfirmPassword" runat="server" TextMode="Password" CssClass="form-control" placeholder="Confirm password"></asp:TextBox>

                                <asp:RequiredFieldValidator ID="rfvConfirmPassword" runat="server"
                                    ControlToValidate="txtConfirmPassword"
                                    ErrorMessage="Confirm password is required"
                                    ForeColor="Red"
                                    Display="Dynamic"></asp:RequiredFieldValidator>

                                <asp:CompareValidator ID="cvPassword" runat="server"
                                    ControlToValidate="txtConfirmPassword"
                                    ControlToCompare="txtPassword"
                                    ErrorMessage="Passwords do not match"
                                    ForeColor="Red"
                                    Display="Dynamic"></asp:CompareValidator>
                            </div>
                        </div>
                    </div>

                    <h5 class="small-heading">Academic Information</h5>

                    <div class="row">
                        <div class="col-md-6">
                            <div class="form-group">
                                <label>District</label>
                                <asp:DropDownList ID="ddlDistrict" runat="server" CssClass="form-control"></asp:DropDownList>

                                <asp:RequiredFieldValidator ID="rfvDistrict" runat="server"
                                    ControlToValidate="ddlDistrict"
                                    InitialValue="0"
                                    ErrorMessage="Please select a district"
                                    ForeColor="Red"
                                    Display="Dynamic"></asp:RequiredFieldValidator>
                            </div>
                        </div>

                        <div class="col-md-6">
                            <div class="form-group">
                                <label>Grade</label>
                                <asp:DropDownList ID="ddlGrade" runat="server" CssClass="form-control"></asp:DropDownList>

                                <asp:RequiredFieldValidator ID="rfvGrade" runat="server"
                                    ControlToValidate="ddlGrade"
                                    InitialValue="0"
                                    ErrorMessage="Please select a grade"
                                    ForeColor="Red"
                                    Display="Dynamic"></asp:RequiredFieldValidator>
                            </div>
                        </div>
                    </div>

                    <div class="form-group">
                        <label>Qualification</label>
                        <asp:TextBox ID="txtQualification" runat="server" CssClass="form-control" placeholder="Example: Grade 10 Result"></asp:TextBox>

                        <asp:RequiredFieldValidator ID="rfvQualification" runat="server"
                            ControlToValidate="txtQualification"
                            ErrorMessage="Qualification is required"
                            ForeColor="Red"
                            Display="Dynamic"></asp:RequiredFieldValidator>
                    </div>

                    <div class="form-group">
                        <label>Result Year</label>
                        <asp:TextBox ID="txtYear" runat="server" CssClass="form-control" placeholder="Example: 2026"></asp:TextBox>

                        <asp:RequiredFieldValidator ID="rfvYear" runat="server"
                            ControlToValidate="txtYear"
                            ErrorMessage="Year is required"
                            ForeColor="Red"
                            Display="Dynamic"></asp:RequiredFieldValidator>

                        <asp:RegularExpressionValidator ID="revYear" runat="server"
                            ControlToValidate="txtYear"
                            ErrorMessage="Year must be 4 digits"
                            ValidationExpression="^[0-9]{4}$"
                            ForeColor="Red"
                            Display="Dynamic"></asp:RegularExpressionValidator>
                    </div>

                    <h5 class="small-heading">Upload Academic Result</h5>

                    <div class="form-group">
                        <label>Academic Result File</label>
                        <asp:FileUpload ID="fuResult" runat="server" CssClass="form-control" />
                        <small class="text-muted">Allowed files: PDF, JPG, JPEG, PNG</small>
                    </div>

                    <asp:Button ID="btnRegister" runat="server"
                        Text="Register Student"
                        CssClass="btn btn-primary btn-block py-3 mt-4"
                        OnClick="btnRegister_Click" />

                    <a href="Login.aspx" class="btn btn-secondary btn-block py-3 mt-3">
                        Already have an account? Login
                    </a>

                    <br />
                    <asp:Label ID="lblMessage" runat="server" CssClass="d-block text-center font-weight-bold"></asp:Label>

                </div>
            </div>
        </div>

    </div>
</div>

</asp:Content>