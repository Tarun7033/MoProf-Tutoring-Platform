<%@ Page Title="" Language="C#" MasterPageFile="~/moprofmaster.master" AutoEventWireup="true" CodeBehind="TutorApprovals.aspx.cs" Inherits="moproff.TutorApprovals" %>

<asp:Content ID="Content1" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">

<style>
    .approval-card {
        transition: 0.3s;
        border-top: 5px solid #2878EB;
    }

    .approval-card:hover {
        transform: translateY(-5px);
        box-shadow: 0 10px 25px rgba(0, 0, 0, 0.12) !important;
    }

    .approval-icon {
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

    .status-pending {
        background-color: #ffc107;
        color: #212529;
    }

    .status-approved {
        background-color: #28a745;
        color: white;
    }

    .status-denied {
        background-color: #dc3545;
        color: white;
    }

    .status-badge {
        padding: 8px 14px;
        border-radius: 20px;
        font-weight: 600;
        display: inline-block;
    }
</style>

<div class="container-fluid py-5">
    <div class="container py-5">

        <div class="section-title text-center position-relative mb-5">
            <h6 class="d-inline-block position-relative text-secondary text-uppercase pb-2">Tutor Approval</h6>
            <h1 class="display-4">Tutor Registration Approvals</h1>
            <p class="text-muted">Admin can approve or deny tutor registration requests.</p>
            <asp:Label ID="lblMessage" runat="server" CssClass="d-block mt-3 font-weight-bold"></asp:Label>
        </div>

        <div class="row">
            <asp:Repeater ID="rptTutors" runat="server" OnItemCommand="rptTutors_ItemCommand">
                <ItemTemplate>
                    <div class="col-lg-4 col-md-6 mb-4">
                        <div class="approval-card bg-white rounded shadow-sm h-100 p-4">

                            <div class="approval-icon">
                                <i class="fa fa-user-check"></i>
                            </div>

                            <h4 class="text-primary text-center mb-3">
                                <%# Eval("Full_Name") %>
                            </h4>

                            <div class="text-center mb-3">
                                <span class='status-badge <%# GetStatusClass(Eval("Approval_Status").ToString()) %>'>
                                    <%# Eval("Approval_Status") %>
                                </span>
                            </div>

                            <p class="mb-2">
                                <i class="fa fa-envelope text-secondary mr-2"></i>
                                <strong>Email:</strong> <%# Eval("Email") %>
                            </p>

                            <p class="mb-2">
                                <i class="fa fa-phone text-secondary mr-2"></i>
                                <strong>Phone:</strong> <%# Eval("Phone") %>
                            </p>

                            <p class="mb-2">
                                <i class="fa fa-map-marker-alt text-secondary mr-2"></i>
                                <strong>District:</strong> <%# Eval("District_Name") %>
                            </p>

                            <p class="mb-2">
                                <i class="fa fa-graduation-cap text-secondary mr-2"></i>
                                <strong>Qualification:</strong> <%# Eval("Qualification") %>
                            </p>

                            <p class="mb-2">
                                <i class="fa fa-tools text-secondary mr-2"></i>
                                <strong>Skills:</strong> <%# Eval("Skills") %>
                            </p>

                            <p class="mb-2">
                                <i class="fa fa-calendar text-secondary mr-2"></i>
                                <strong>Registered:</strong> <%# Eval("Registration_Date", "{0:dd/MM/yyyy}") %>
                            </p>

                            <p class="mb-3">
                                <i class="fa fa-file text-secondary mr-2"></i>
                                <strong>CV:</strong>
                                <a href='<%# "Uploads/CV/" + Eval("Upload_CV") %>' target="_blank">View CV</a>
                            </p>

                            <hr />

                            <asp:LinkButton ID="btnApprove" runat="server"
                                Text="Approve Tutor"
                                CssClass="btn btn-success btn-block mb-2"
                                CommandName="ApproveTutor"
                                CommandArgument='<%# Eval("Tutor_Id") %>'
                                Visible='<%# Eval("Approval_Status").ToString() != "Approved" %>'
                                CausesValidation="false"
                                OnClientClick="return confirm('Are you sure you want to approve this tutor?');">
                            </asp:LinkButton>

                            <asp:LinkButton ID="btnDeny" runat="server"
                                Text="Deny Tutor"
                                CssClass="btn btn-danger btn-block"
                                CommandName="DenyTutor"
                                CommandArgument='<%# Eval("Tutor_Id") %>'
                                Visible='<%# Eval("Approval_Status").ToString() != "Denied" %>'
                                CausesValidation="false"
                                OnClientClick="return confirm('Are you sure you want to deny this tutor?');">
                            </asp:LinkButton>

                        </div>
                    </div>
                </ItemTemplate>
            </asp:Repeater>
        </div>

        <div class="text-center mt-4">
            <a href="AdminDashboard.aspx" class="btn btn-secondary px-5 py-3">
                Back to Admin Dashboard
            </a>
        </div>

    </div>
</div>

<script>
    window.addEventListener("pageshow", function (event) {
        if (event.persisted) {
            window.location.reload();
        }
    });
</script>

</asp:Content>