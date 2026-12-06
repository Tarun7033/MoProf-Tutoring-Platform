<%@ Page Title="" Language="C#" MasterPageFile="~/moprofmaster.master" AutoEventWireup="true" CodeBehind="EditSubject.aspx.cs" Inherits="moproff.EditSubject" %>

<asp:Content ID="Content1" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">

<style>
    .edit-card {
        transition: 0.3s;
        border-top: 5px solid #2878EB;
    }

    .edit-card:hover {
        box-shadow: 0 10px 25px rgba(0, 0, 0, 0.12) !important;
    }
</style>

<div class="container-fluid py-5">
    <div class="container py-5">

        <div class="section-title text-center position-relative mb-5">
            <h6 class="d-inline-block position-relative text-secondary text-uppercase pb-2">F6 Edit Subject</h6>
            <h1 class="display-4">Update Subject Details</h1>
            <p class="text-muted">Tutors can amend subject information such as fees, schedule, location and availability.</p>
        </div>

        <div class="row justify-content-center">
            <div class="col-lg-8">
                <div class="edit-card bg-white rounded shadow-sm p-5">

                    <asp:ValidationSummary ID="ValidationSummary1" runat="server"
                        ForeColor="Red"
                        HeaderText="Please fix the following errors:"
                        CssClass="mb-3" />

                    <div class="form-group">
                        <label>Subject Name</label>
                        <asp:TextBox ID="txtSubjectName" runat="server" CssClass="form-control"></asp:TextBox>

                        <asp:RequiredFieldValidator ID="rfvSubjectName" runat="server"
                            ControlToValidate="txtSubjectName"
                            ErrorMessage="Subject name is required"
                            ForeColor="Red"
                            Display="Dynamic"></asp:RequiredFieldValidator>
                    </div>

                    <div class="form-group">
                        <label>Fees</label>
                        <asp:TextBox ID="txtFees" runat="server" CssClass="form-control"></asp:TextBox>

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

                    <div class="form-group">
                        <label>Schedule</label>
                        <asp:TextBox ID="txtSchedule" runat="server" CssClass="form-control" placeholder="Example: Saturday 10:00 - 12:00"></asp:TextBox>

                        <asp:RequiredFieldValidator ID="rfvSchedule" runat="server"
                            ControlToValidate="txtSchedule"
                            ErrorMessage="Schedule is required"
                            ForeColor="Red"
                            Display="Dynamic"></asp:RequiredFieldValidator>
                    </div>

                    <div class="form-group">
                        <label>Availability</label>
                        <asp:DropDownList ID="ddlAvailability" runat="server" CssClass="form-control">
                            <asp:ListItem>Available</asp:ListItem>
                            <asp:ListItem>Unavailable</asp:ListItem>
                        </asp:DropDownList>
                    </div>

                    <div class="form-group">
                        <label>Location</label>
                        <asp:TextBox ID="txtLocation" runat="server" CssClass="form-control"></asp:TextBox>

                        <asp:RequiredFieldValidator ID="rfvLocation" runat="server"
                            ControlToValidate="txtLocation"
                            ErrorMessage="Location is required"
                            ForeColor="Red"
                            Display="Dynamic"></asp:RequiredFieldValidator>
                    </div>

                    <div class="form-group">
                        <label>Teaching Experience</label>
                        <asp:TextBox ID="txtTeachingExperience" runat="server" CssClass="form-control" placeholder="Example: 3 years"></asp:TextBox>
                    </div>

                    <asp:Button ID="btnUpdateSubject" runat="server"
                        Text="Update Subject"
                        CssClass="btn btn-primary btn-block py-3"
                        OnClick="btnUpdateSubject_Click" />

                    <a href="ManageSubjects.aspx" class="btn btn-secondary btn-block py-3 mt-3">
                        Back to Manage Subjects
                    </a>

                    <br />
                    <asp:Label ID="lblMessage" runat="server"></asp:Label>

                </div>
            </div>
        </div>

    </div>
</div>

</asp:Content>