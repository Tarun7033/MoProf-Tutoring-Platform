<%@ Page Title="" Language="C#" MasterPageFile="~/moprofmaster.master" AutoEventWireup="true" CodeBehind="ViewAnnouncements.aspx.cs" Inherits="moproff.ViewAnnouncements" %>

<asp:Content ID="Content1" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">

<style>
    .announcement-card {
        transition: 0.3s;
        border-left: 5px solid #2878EB;
    }

    .announcement-card:hover {
        transform: translateY(-5px);
        box-shadow: 0 10px 25px rgba(0, 0, 0, 0.12) !important;
    }

    .announcement-icon {
        width: 55px;
        height: 55px;
        border-radius: 50%;
        background-color: #2878EB;
        color: white;
        display: flex;
        align-items: center;
        justify-content: center;
        font-size: 24px;
    }
</style>

<div class="container-fluid py-5">
    <div class="container py-5">

        <div class="section-title text-center position-relative mb-5">
            <h6 class="d-inline-block position-relative text-secondary text-uppercase pb-2">Announcements</h6>
            <h1 class="display-4">Latest Announcements</h1>
            <p class="text-muted">Stay updated with important messages from tutors.</p>
            <asp:Label ID="lblMessage" runat="server" CssClass="d-block mt-3"></asp:Label>
        </div>

        <div class="row">
            <asp:Repeater ID="rptAnnouncements" runat="server">
                <ItemTemplate>
                    <div class="col-lg-6 col-md-12 mb-4">
                        <div class="announcement-card bg-white rounded shadow-sm h-100 p-4">

                            <div class="d-flex align-items-center mb-4">
                                <div class="announcement-icon mr-3">
                                    <i class="fa fa-bullhorn"></i>
                                </div>

                                <div>
                                    <span class="badge badge-primary px-3 py-2">Announcement</span>
                                    <br />
                                    <small class="text-muted">
                                        Posted on <%# Eval("Posted_Date", "{0:dd/MM/yyyy}") %>
                                    </small>
                                </div>
                            </div>

                            <h4 class="text-primary mb-3">
                                <%# Eval("Title") %>
                            </h4>

                            <p class="text-dark mb-4" style="line-height: 1.7;">
                                <%# Eval("Message") %>
                            </p>

                            <hr />

                            <p class="mb-0 text-muted">
                                <i class="fa fa-user text-secondary mr-2"></i>
                                <strong>Posted by:</strong> <%# Eval("Full_Name") %>
                            </p>

                        </div>
                    </div>
                </ItemTemplate>
            </asp:Repeater>
        </div>

    </div>
</div>

</asp:Content>