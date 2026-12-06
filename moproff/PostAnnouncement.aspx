<%@ Page Title="" Language="C#" MasterPageFile="~/moprofmaster.master" AutoEventWireup="true" CodeBehind="PostAnnouncement.aspx.cs" Inherits="moproff.PostAnnouncement" %>

<asp:Content ID="Content1" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">

<style>
    .announcement-form-card {
        transition: 0.3s;
        border-top: 5px solid #2878EB;
    }

    .announcement-form-card:hover {
        box-shadow: 0 10px 25px rgba(0, 0, 0, 0.12) !important;
    }

    .announcement-form-icon {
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
            <h6 class="d-inline-block position-relative text-secondary text-uppercase pb-2">Announcement</h6>
            <h1 class="display-4">Post Announcement</h1>
            <p class="text-muted">Tutors can post announcements that students can view.</p>
        </div>

        <div class="row justify-content-center">
            <div class="col-lg-8">
                <div class="announcement-form-card bg-white rounded shadow-sm p-5">

                    <div class="announcement-form-icon">
                        <i class="fa fa-bullhorn"></i>
                    </div>

                    <asp:ValidationSummary ID="ValidationSummary1" runat="server"
                        ForeColor="Red"
                        HeaderText="Please fix the following errors:"
                        CssClass="alert alert-danger" />

                    <h5 class="small-heading">Announcement Details</h5>

                    <div class="form-group">
                        <label>Title</label>
                        <asp:TextBox ID="txtTitle" runat="server" CssClass="form-control" placeholder="Example: New Mathematics Batch Starting"></asp:TextBox>

                        <asp:RequiredFieldValidator ID="rfvTitle" runat="server"
                            ControlToValidate="txtTitle"
                            ErrorMessage="Title is required"
                            ForeColor="Red"
                            Display="Dynamic"></asp:RequiredFieldValidator>
                    </div>

                    <div class="form-group">
                        <label>Message</label>
                        <asp:TextBox ID="txtMessage" runat="server"
                            CssClass="form-control"
                            TextMode="MultiLine"
                            Rows="6"
                            placeholder="Enter announcement message"></asp:TextBox>

                        <asp:RequiredFieldValidator ID="rfvMessage" runat="server"
                            ControlToValidate="txtMessage"
                            ErrorMessage="Message is required"
                            ForeColor="Red"
                            Display="Dynamic"></asp:RequiredFieldValidator>
                    </div>

                    <asp:Button ID="btnPostAnnouncement" runat="server"
                        Text="Post Announcement"
                        CssClass="btn btn-primary btn-block py-3 mt-4"
                        OnClick="btnPostAnnouncement_Click" />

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