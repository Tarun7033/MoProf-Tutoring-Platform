<%@ Page Title="" Language="C#" MasterPageFile="~/moprofmaster.master" AutoEventWireup="true" CodeBehind="CreateSubject.aspx.cs" Inherits="moproff.CreateSubject" %>

<asp:Content ID="Content1" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">

<style>
    .create-subject-card {
        transition: 0.3s;
        border-top: 5px solid #2878EB;
    }

    .create-subject-card:hover {
        box-shadow: 0 10px 25px rgba(0, 0, 0, 0.12) !important;
    }

    .form-icon {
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
            <h6 class="d-inline-block position-relative text-secondary text-uppercase pb-2">Create Subject</h6>
            <h1 class="display-4">Create a New Subject</h1>
            <p class="text-muted">Tutors can add subject details, fees, schedule, availability and teaching information.</p>
        </div>

        <div class="row justify-content-center">
            <div class="col-lg-9">
                <div class="create-subject-card bg-white rounded shadow-sm p-5">

                    <div class="form-icon">
                        <i class="fa fa-book"></i>
                    </div>

                    <asp:ValidationSummary ID="ValidationSummary1" runat="server"
                        ForeColor="Red"
                        HeaderText="Please fix the following errors:"
                        CssClass="alert alert-danger" />

                    <h5 class="small-heading">Subject Information</h5>

                    <div class="row">
                        <div class="col-md-6">
                            <div class="form-group">
                                <label>Subject Name</label>
                                <asp:TextBox ID="txtSubjectName" runat="server" CssClass="form-control" placeholder="Example: Mathematics"></asp:TextBox>

                                <asp:RequiredFieldValidator ID="rfvSubjectName" runat="server"
                                    ControlToValidate="txtSubjectName"
                                    ErrorMessage="Subject name is required"
                                    ForeColor="Red"
                                    Display="Dynamic"></asp:RequiredFieldValidator>
                            </div>
                        </div>

                        <div class="col-md-6">
                            <div class="form-group">
                                <label>Fees</label>
                                <asp:TextBox ID="txtFees" runat="server" CssClass="form-control" placeholder="Example: 500"></asp:TextBox>

                                <asp:RequiredFieldValidator ID="rfvFees" runat="server"
                                    ControlToValidate="txtFees"
                                    ErrorMessage="Fees is required"
                                    ForeColor="Red"
                                    Display="Dynamic"></asp:RequiredFieldValidator>

                                <asp:RegularExpressionValidator ID="revFees" runat="server"
                                    ControlToValidate="txtFees"
                                    ErrorMessage="Fees must be a valid number"
                                    ValidationExpression="^\d+(\.\d{1,2})?$"
                                    ForeColor="Red"
                                    Display="Dynamic"></asp:RegularExpressionValidator>
                            </div>
                        </div>
                    </div>

                    <div class="form-group">
                        <label>Schedule</label>
                        <asp:TextBox ID="txtSchedule" runat="server" CssClass="form-control" placeholder="Example: Saturday 10:00 - 12:00"></asp:TextBox>

                        <asp:RequiredFieldValidator ID="rfvSchedule" runat="server"
                            ControlToValidate="txtSchedule"
                            ErrorMessage="Schedule is required"
                            ForeColor="Red"
                            Display="Dynamic"></asp:RequiredFieldValidator>
                    </div>

                    <div class="row">
                        <div class="col-md-6">
                            <div class="form-group">
                                <label>Availability</label>
                                <asp:DropDownList ID="ddlAvailability" runat="server" CssClass="form-control">
                                    <asp:ListItem>Available</asp:ListItem>
                                    <asp:ListItem>Unavailable</asp:ListItem>
                                </asp:DropDownList>
                            </div>
                        </div>

                        <div class="col-md-6">
                            <div class="form-group">
                                <label>Location</label>
                                <asp:TextBox ID="txtLocation" runat="server" CssClass="form-control" placeholder="Example: Moka"></asp:TextBox>

                                <asp:RequiredFieldValidator ID="rfvLocation" runat="server"
                                    ControlToValidate="txtLocation"
                                    ErrorMessage="Location is required"
                                    ForeColor="Red"
                                    Display="Dynamic"></asp:RequiredFieldValidator>
                            </div>
                        </div>
                    </div>

                    <div class="form-group">
                        <label>Teaching Experience</label>
                        <asp:TextBox ID="txtTeachingExperience" runat="server" CssClass="form-control" placeholder="Example: 3 years experience teaching Mathematics"></asp:TextBox>
                    </div>

                    <h5 class="small-heading">Category Details</h5>

                    <div class="form-group">
                        <label>Category</label>
                        <asp:DropDownList ID="ddlCategory" runat="server" CssClass="form-control"></asp:DropDownList>

                        <asp:RequiredFieldValidator ID="rfvCategory" runat="server"
                            ControlToValidate="ddlCategory"
                            InitialValue="-- Select Category --"
                            ErrorMessage="Please select a category"
                            ForeColor="Red"
                            Display="Dynamic"></asp:RequiredFieldValidator>
                    </div>

                    <h5 class="small-heading">Location and Grade Details</h5>

                    <div class="row">
                        <div class="col-md-6">
                            <div class="form-group">
                                <label>District</label>
                                <asp:DropDownList ID="ddlDistrict" runat="server" CssClass="form-control"></asp:DropDownList>

                                <asp:RequiredFieldValidator ID="rfvDistrict" runat="server"
                                    ControlToValidate="ddlDistrict"
                                    InitialValue="-- Select District --"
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
                                    InitialValue="-- Select Grade --"
                                    ErrorMessage="Please select a grade"
                                    ForeColor="Red"
                                    Display="Dynamic"></asp:RequiredFieldValidator>
                            </div>
                        </div>
                    </div>

                    <asp:Button ID="btnCreateSubject" runat="server"
                        Text="Create Subject"
                        CssClass="btn btn-primary btn-block py-3 mt-4"
                        OnClick="btnCreateSubject_Click"
                        CausesValidation="true" />

                    <a href="ManageSubjects.aspx" class="btn btn-secondary btn-block py-3 mt-3">
                        View Manage Subjects
                    </a>

                    <br />
                    <asp:Label ID="lblMessage" runat="server" CssClass="d-block text-center font-weight-bold"></asp:Label>

                </div>
            </div>
        </div>

    </div>
</div>

</asp:Content>