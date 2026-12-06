<%@ Page Title="" Language="C#" MasterPageFile="~/moprofmaster.master" AutoEventWireup="true" CodeBehind="StudentDashboard.aspx.cs" Inherits="moproff.StudentDashboard" %>

<asp:Content ID="Content1" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">

<style>
    .dashboard-card {
        transition: 0.3s;
        border-top: 5px solid #2878EB;
    }

    .dashboard-card:hover {
        transform: translateY(-6px);
        box-shadow: 0 12px 28px rgba(0, 0, 0, 0.15) !important;
    }

    .dashboard-icon {
        width: 70px;
        height: 70px;
        border-radius: 50%;
        background-color: #2878EB;
        color: white;
        display: flex;
        align-items: center;
        justify-content: center;
        font-size: 30px;
        margin: 0 auto 22px auto;
    }

    .dashboard-welcome-box {
        background: linear-gradient(135deg, #2878EB, #1d5fc0);
        border-radius: 12px;
        color: white;
        padding: 35px;
        margin-bottom: 50px;
        box-shadow: 0 10px 25px rgba(0, 0, 0, 0.12);
    }

    .dashboard-welcome-box h2 {
        color: white;
        margin-bottom: 10px;
    }

    .dashboard-welcome-box p {
        color: white;
        margin-bottom: 0;
    }
</style>

<div class="container-fluid py-5">
    <div class="container py-5">

        <div class="section-title text-center position-relative mb-5">
            <h6 class="d-inline-block position-relative text-secondary text-uppercase pb-2">Student Dashboard</h6>
            <h1 class="display-4">Find Your Private Tutor</h1>
        </div>

        <div class="dashboard-welcome-box text-center">
            <h2>
                <i class="fa fa-user-graduate mr-2"></i>
                Student Area
            </h2>
            <asp:Label ID="lblWelcome" runat="server" CssClass="d-block font-weight-bold mb-2"></asp:Label>
            <p>Search subjects, view tutor profiles and keep updated with tutor announcements.</p>
        </div>

        <div class="row">

            <div class="col-lg-4 col-md-6 mb-4">
                <div class="dashboard-card bg-white rounded shadow-sm p-4 text-center h-100">
                    <div class="dashboard-icon">
                        <i class="fa fa-book"></i>
                    </div>

                    <h4 class="text-primary mb-3">View Subjects</h4>
                    <p class="text-muted">
                        Browse available private tuition subjects by tutor, category, district and grade.
                    </p>

                    <a href="default.aspx" class="btn btn-primary btn-block mt-4">
                        View Subjects
                    </a>
                </div>
            </div>

            <div class="col-lg-4 col-md-6 mb-4">
                <div class="dashboard-card bg-white rounded shadow-sm p-4 text-center h-100">
                    <div class="dashboard-icon">
                        <i class="fa fa-user-tie"></i>
                    </div>

                    <h4 class="text-primary mb-3">View Tutors</h4>
                    <p class="text-muted">
                        Browse tutor profiles, qualifications, skills, experience and availability.
                    </p>

                    <a href="ViewTutors.aspx" class="btn btn-primary btn-block mt-4">
                        View Tutors
                    </a>
                </div>
            </div>

            <div class="col-lg-4 col-md-6 mb-4">
                <div class="dashboard-card bg-white rounded shadow-sm p-4 text-center h-100">
                    <div class="dashboard-icon">
                        <i class="fa fa-bullhorn"></i>
                    </div>

                    <h4 class="text-primary mb-3">Announcements</h4>
                    <p class="text-muted">
                        Read the latest announcements posted by tutors for students.
                    </p>

                    <a href="ViewAnnouncements.aspx" class="btn btn-primary btn-block mt-4">
                        Announcements
                    </a>
                </div>
            </div>

            <div class="col-lg-4 col-md-6 mb-4">
    <div class="dashboard-card bg-white rounded shadow-sm p-4 text-center h-100">
        <div class="dashboard-icon">
            <i class="fa fa-calendar-check"></i>
        </div>

        <h4 class="text-primary mb-3">My Reservations</h4>
        <p class="text-muted">
            View your booking requests and check whether they are pending, accepted or rejected.
        </p>

        <a href="MyReservations.aspx" class="btn btn-primary btn-block mt-4">
            View Reservations
        </a>
    </div>
</div>
            <div class="col-lg-4 col-md-6 mb-4">
    <div class="dashboard-card bg-white rounded shadow-sm p-4 text-center h-100">
        <div class="dashboard-icon">
            <i class="fa fa-star"></i>
        </div>

        <h4 class="text-primary mb-3">Add Recommendation</h4>
        <p class="text-muted">
            Rate and recommend a tutor based on your learning experience.
        </p>

        <a href="AddRecommendation.aspx" class="btn btn-primary btn-block mt-4">
            Add Recommendation
        </a>
    </div>
</div>

        </div>

        <div class="text-center mt-5">
            <a href="Logout.aspx" class="btn btn-danger px-5 py-3">
                <i class="fa fa-sign-out-alt mr-2"></i>
                Logout
            </a>
        </div>

    </div>
</div>

</asp:Content>