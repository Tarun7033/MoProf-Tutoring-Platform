<%@ Page Title="" Language="C#" MasterPageFile="~/moprofmaster.master" AutoEventWireup="true" CodeBehind="EditTutorProfile.aspx.cs" Inherits="moproff.EditTutorProfile" %>

<asp:Content ID="Content1" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">

<style>
    .profile-card {
        transition: 0.3s;
        border-top: 5px solid #2878EB;
    }

    .profile-card:hover {
        transform: translateY(-4px);
        box-shadow: 0 10px 25px rgba(0, 0, 0, 0.12) !important;
    }

    .profile-icon {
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
            <h6 class="d-inline-block position-relative text-secondary text-uppercase pb-2">Tutor Profile</h6>
            <h1 class="display-4">Amend Tutor Profile</h1>
            <p class="text-muted">Tutors can update their personal and professional details.</p>
        </div>

        <div class="row justify-content-center">
            <div class="col-lg-8">
                <div class="profile-card bg-white rounded shadow-sm p-5">

                    <div class="profile-icon">
                        <i class="fa fa-user-edit"></i>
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

                        <small class="text-muted">After updating, you will login using this new email.</small>
                    </div>

                    <div class="form-group">
                        <label>Phone</label>
                        <asp:TextBox ID="txtPhone" runat="server" CssClass="form-control" placeholder="Enter phone number"></asp:TextBox>

                        <asp:RequiredFieldValidator ID="rfvPhone" runat="server"
                            ControlToValidate="txtPhone"
                            ErrorMessage="Phone number is required"
                            ForeColor="Red"
                            Display="Dynamic"></asp:RequiredFieldValidator>
                    </div>

                    <h5 class="small-heading">Professional Information</h5>

                    <div class="form-group">
                        <label>Qualification</label>
                        <asp:TextBox ID="txtQualification" runat="server" CssClass="form-control" placeholder="Enter qualification"></asp:TextBox>

                        <asp:RequiredFieldValidator ID="rfvQualification" runat="server"
                            ControlToValidate="txtQualification"
                            ErrorMessage="Qualification is required"
                            ForeColor="Red"
                            Display="Dynamic"></asp:RequiredFieldValidator>
                    </div>

                    <div class="form-group">
                        <label>Skills</label>
                        <asp:TextBox ID="txtSkills" runat="server" CssClass="form-control" TextMode="MultiLine" Rows="4" placeholder="Enter skills"></asp:TextBox>

                        <asp:RequiredFieldValidator ID="rfvSkills" runat="server"
                            ControlToValidate="txtSkills"
                            ErrorMessage="Skills are required"
                            ForeColor="Red"
                            Display="Dynamic"></asp:RequiredFieldValidator>
                    </div>

                    <div class="form-group">
                        <label>Experience Years</label>
                        <asp:TextBox ID="txtExperienceYears" runat="server" CssClass="form-control" placeholder="Example: 3"></asp:TextBox>

                        <asp:RequiredFieldValidator ID="rfvExperienceYears" runat="server"
                            ControlToValidate="txtExperienceYears"
                            ErrorMessage="Experience years is required"
                            ForeColor="Red"
                            Display="Dynamic"></asp:RequiredFieldValidator>

                        <asp:RegularExpressionValidator ID="revExperienceYears" runat="server"
                            ControlToValidate="txtExperienceYears"
                            ErrorMessage="Experience years must be a number"
                            ValidationExpression="^\d+$"
                            ForeColor="Red"
                            Display="Dynamic"></asp:RegularExpressionValidator>
                    </div>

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

                    <asp:Button ID="btnUpdateProfile" runat="server"
                        Text="Update Profile"
                        CssClass="btn btn-primary btn-block py-3 mt-4"
                        OnClick="btnUpdateProfile_Click" />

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