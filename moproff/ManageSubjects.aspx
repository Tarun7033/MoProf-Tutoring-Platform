<%@ Page Title="" Language="C#" MasterPageFile="~/moprofmaster.master" AutoEventWireup="true" CodeBehind="ManageSubjects.aspx.cs" Inherits="moproff.ManageSubjects" %>

<asp:Content ID="Content1" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">

<style>
    .manage-subject-card {
        transition: 0.3s;
        border-top: 5px solid #2878EB;
    }

    .manage-subject-card:hover {
        transform: translateY(-5px);
        box-shadow: 0 10px 25px rgba(0, 0, 0, 0.12) !important;
    }

    .subject-icon {
        width: 58px;
        height: 58px;
        border-radius: 50%;
        background-color: #2878EB;
        color: white;
        display: flex;
        align-items: center;
        justify-content: center;
        font-size: 25px;
        margin: 0 auto 18px auto;
    }
</style>

<div class="container-fluid py-5">
    <div class="container py-5">

        <div class="section-title text-center position-relative mb-5">
            <h6 class="d-inline-block position-relative text-secondary text-uppercase pb-2"></h6>
            <h1 class="display-4">Manage Subjects</h1>
            <p class="text-muted">Tutors can update or remove the subjects they created.</p>
            <asp:Label ID="lblMessage" runat="server" CssClass="d-block mt-3"></asp:Label>
        </div>

        <div class="row">
            <asp:Repeater ID="rptManageSubjects" runat="server" OnItemCommand="rptManageSubjects_ItemCommand">
                <ItemTemplate>
                    <div class="col-lg-4 col-md-6 mb-4">
                        <div class="manage-subject-card bg-white rounded shadow-sm h-100 p-4">

                            <div class="subject-icon">
                                <i class="fa fa-book"></i>
                            </div>

                            <h4 class="text-primary text-center mb-3">
                                <%# Eval("Subject_Name") %>
                            </h4>

                            <div class="mb-3 text-center">
                                <span class="badge badge-primary">
                                    <%# Eval("Availability") %>
                                </span>
                            </div>

                            <p class="mb-2">
                                <i class="fa fa-money-bill text-secondary mr-2"></i>
                                <strong>Fees:</strong> Rs <%# Eval("Fees") %>
                            </p>

                            <p class="mb-2">
                                <i class="fa fa-calendar text-secondary mr-2"></i>
                                <strong>Schedule:</strong> <%# Eval("Schedule") %>
                            </p>

                            <p class="mb-2">
                                <i class="fa fa-map-marker-alt text-secondary mr-2"></i>
                                <strong>Location:</strong> <%# Eval("Location") %>
                            </p>

                            <p class="mb-3">
                                <i class="fa fa-chalkboard-teacher text-secondary mr-2"></i>
                                <strong>Experience:</strong> <%# Eval("Teaching_Experience") %>
                            </p>

                            <hr />

                            <div class="row">
                                <div class="col-6">
                                    <a href='EditSubject.aspx?id=<%# Eval("Subject_Id") %>' class="btn btn-warning btn-block">
                                        Edit
                                    </a>
                                </div>

                                <div class="col-6">
                                    <asp:LinkButton ID="btnDelete" runat="server"
                                        Text="Delete"
                                        CssClass="btn btn-danger btn-block"
                                        CommandName="DeleteSubject"
                                        CommandArgument='<%# Eval("Subject_Id") %>'
                                        CausesValidation="false"
                                        OnClientClick="return confirm('Are you sure you want to delete this subject?');">
                                    </asp:LinkButton>
                                </div>
                            </div>

                        </div>
                    </div>
                </ItemTemplate>
            </asp:Repeater>
        </div>

    </div>
</div>

</asp:Content>