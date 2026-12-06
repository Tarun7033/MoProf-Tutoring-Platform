<%@ Page Title="" Language="C#" MasterPageFile="~/moprofmaster.master" AutoEventWireup="true" CodeBehind="AdminDashboard.aspx.cs" Inherits="moproff.AdminDashboard" %>

<asp:Content ID="Content1" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">

<style>
    .dashboard-card {
        transition: 0.3s;
        border-top: 5px solid #2878EB;
    }

    .dashboard-card:hover {
        transform: translateY(-5px);
        box-shadow: 0 10px 25px rgba(0, 0, 0, 0.12) !important;
    }

    .dashboard-icon {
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

    .welcome-box {
        background: linear-gradient(135deg, #2878EB, #6C63FF);
        color: white;
        border-radius: 12px;
        padding: 35px;
        margin-bottom: 40px;
        box-shadow: 0 10px 25px rgba(0, 0, 0, 0.15);
    }
</style>

<div class="container-fluid py-5">
    <div class="container py-5">

        <div class="welcome-box text-center">
            <h1 class="mb-3">Admin Dashboard</h1>
            <asp:Label ID="lblWelcome" runat="server" CssClass="h4 d-block"></asp:Label>
            <p class="mb-0 mt-3">Manage users, tutor approvals, categories and platform analytics.</p>
        </div>

        <div class="row">

            <div class="col-lg-4 col-md-6 mb-4">
                <div class="dashboard-card bg-white rounded shadow-sm p-4 text-center h-100">
                    <div class="dashboard-icon">
                        <i class="fa fa-users"></i>
                    </div>

                    <h4 class="text-primary mb-3">View Users</h4>
                    <p class="text-muted">
                        View and search registered students and tutors.
                    </p>

                   <a href="ViewUsers.aspx" class="btn btn-primary btn-block mt-4">
    View Users
</a>


                </div>
            </div>

            <div class="col-lg-4 col-md-6 mb-4">
                <div class="dashboard-card bg-white rounded shadow-sm p-4 text-center h-100">
                    <div class="dashboard-icon">
                        <i class="fa fa-user-check"></i>
                    </div>

                    <h4 class="text-primary mb-3">Tutor Approvals</h4>
                    <p class="text-muted">
                        Accept or deny tutor registration requests.
                    </p>

                    <a href="TutorApprovals.aspx" class="btn btn-primary btn-block mt-4">
                        Manage Approvals
                    </a>
                </div>
            </div>

            <div class="col-lg-4 col-md-6 mb-4">
                <div class="dashboard-card bg-white rounded shadow-sm p-4 text-center h-100">
                    <div class="dashboard-icon">
                        <i class="fa fa-layer-group"></i>
                    </div>

                    <h4 class="text-primary mb-3">Manage Data</h4>
                    <p class="text-muted">
                        Manage categories, grade levels and districts.
                    </p>

                    <a href="ManageData.aspx" class="btn btn-primary btn-block mt-4">
    Manage Data
</a>
                  
                </div>
            </div>

            <div class="col-lg-4 col-md-6 mb-4">
                <div class="dashboard-card bg-white rounded shadow-sm p-4 text-center h-100">
                    <div class="dashboard-icon">
                        <i class="fa fa-chart-bar"></i>
                    </div>

                    <h4 class="text-primary mb-3">Analytics</h4>
                    <p class="text-muted">
                        View number of students, tutors, subjects and bookings.
                    </p>

                    <a href="Analytics.aspx" class="btn btn-primary btn-block mt-4">
                        View Analytics
                    </a>
                </div>
            </div>

            <div class="col-lg-4 col-md-6 mb-4">
                <div class="dashboard-card bg-white rounded shadow-sm p-4 text-center h-100">
                    <div class="dashboard-icon">
                        <i class="fa fa-sign-out-alt"></i>
                    </div>

                    <h4 class="text-primary mb-3">Logout</h4>
                    <p class="text-muted">
                        Sign out from your admin account securely.
                    </p>

                    <a href="Logout.aspx" class="btn btn-danger btn-block mt-4">
                        Logout
                    </a>
                </div>
            </div>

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