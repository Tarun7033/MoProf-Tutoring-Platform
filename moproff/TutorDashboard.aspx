<%@ Page Title="" Language="C#" MasterPageFile="~/moprofmaster.master" AutoEventWireup="true" CodeBehind="TutorDashboard.aspx.cs" Inherits="moproff.TutorDashboard" %>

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
            <h6 class="d-inline-block position-relative text-secondary text-uppercase pb-2">Tutor Dashboard</h6>
            <h1 class="display-4">Manage Your Tutor Account</h1>
        </div>

        <div class="dashboard-welcome-box text-center">
            <h2>
                <i class="fa fa-chalkboard-teacher mr-2"></i>
                Tutor Area
            </h2>
            <asp:Label ID="lblWelcome" runat="server" CssClass="d-block font-weight-bold mb-2"></asp:Label>
            <p>Create subjects, manage your tuition details and view student academic results.</p>
        </div>

        <div class="row">

            <div class="col-lg-4 col-md-6 mb-4">
                <div class="dashboard-card bg-white rounded shadow-sm p-4 text-center h-100">
                    <div class="dashboard-icon">
                        <i class="fa fa-plus-circle"></i>
                    </div>

                    <h4 class="text-primary mb-3">Create Subject</h4>
                    <p class="text-muted">
                        Add a new subject with fees, schedule, availability, location and teaching experience.
                    </p>

                    <a href="CreateSubject.aspx" class="btn btn-primary btn-block mt-4">
                        Create Subject
                    </a>
                </div>
            </div>

            <div class="col-lg-4 col-md-6 mb-4">
                <div class="dashboard-card bg-white rounded shadow-sm p-4 text-center h-100">
                    <div class="dashboard-icon">
                        <i class="fa fa-edit"></i>
                    </div>

                    <h4 class="text-primary mb-3">Manage Subjects</h4>
                    <p class="text-muted">
                        Update subject information or remove subjects that are no longer available.
                    </p>

                    <a href="ManageSubjects.aspx" class="btn btn-primary btn-block mt-4">
                        Manage Subjects
                    </a>
                </div>
            </div>

            <div class="col-lg-4 col-md-6 mb-4">
                <div class="dashboard-card bg-white rounded shadow-sm p-4 text-center h-100">
                    <div class="dashboard-icon">
                        <i class="fa fa-file-alt"></i>
                    </div>

                    <h4 class="text-primary mb-3">Student Results</h4>
                    <p class="text-muted">
                        View student academic result uploads before accepting or guiding students.
                    </p>

                    <a href="ViewStudentResults.aspx" class="btn btn-primary btn-block mt-4">
                        View Results
                    </a>
                </div>
            </div>

            <div class="col-lg-4 col-md-6 mb-4">
    <div class="dashboard-card bg-white rounded shadow-sm p-4 text-center h-100">
        <div class="dashboard-icon">
            <i class="fa fa-bullhorn"></i>
        </div>

        <h4 class="text-primary mb-3">Post Announcement</h4>
        <p class="text-muted">
            Share updates, class notices or important messages with students.
        </p>

        <a href="PostAnnouncement.aspx" class="btn btn-primary btn-block mt-4">
            Post Announcement
        </a>
    </div>
</div>

            <div class="col-lg-4 col-md-6 mb-4">
    <div class="dashboard-card bg-white rounded shadow-sm p-4 text-center h-100">
        <div class="dashboard-icon">
            <i class="fa fa-calendar-check"></i>
        </div>

        <h4 class="text-primary mb-3">Booking Requests</h4>
        <p class="text-muted">
            View student seat reservations and accept or reject booking requests.
        </p>

        <a href="ViewBookings.aspx" class="btn btn-primary btn-block mt-4">
            View Bookings
        </a>
    </div>
</div>

            <div class="col-lg-4 col-md-6 mb-4">
    <div class="dashboard-card bg-white rounded shadow-sm p-4 text-center h-100">
        <div class="dashboard-icon">
            <i class="fa fa-toggle-on"></i>
        </div>

        <h4 class="text-primary mb-3">Availability Status</h4>
        <p class="text-muted">
            Mark your tutor account as available or unavailable for students.
        </p>

        <a href="UpdateAvailability.aspx" class="btn btn-primary btn-block mt-4">
            Update Status
        </a>
    </div>
</div>

            <div class="col-lg-4 col-md-6 mb-4">
    <div class="dashboard-card bg-white rounded shadow-sm p-4 text-center h-100">
        <div class="dashboard-icon">
            <i class="fa fa-key"></i>
        </div>

        <h4 class="text-primary mb-3">Change Password</h4>
        <p class="text-muted">
            Update your tutor account password securely using your current password.
        </p>

        <a href="ChangePassword.aspx" class="btn btn-primary btn-block mt-4">
            Change Password
        </a>
    </div>
</div>
            <div class="col-lg-4 col-md-6 mb-4">
    <div class="dashboard-card bg-white rounded shadow-sm p-4 text-center h-100">
        <div class="dashboard-icon">
            <i class="fa fa-user-edit"></i>
        </div>

        <h4 class="text-primary mb-3">Edit Profile</h4>
        <p class="text-muted">
            Update your tutor profile, qualification, skills and experience details.
        </p>

        <a href="EditTutorProfile.aspx" class="btn btn-primary btn-block mt-4">
            Edit Profile
        </a>
    </div>
</div>

            <div class="col-lg-4 col-md-6 mb-4">
    <div class="dashboard-card bg-white rounded shadow-sm p-4 text-center h-100">
        <div class="dashboard-icon">
            <i class="fa fa-users"></i>
        </div>

        <h4 class="text-primary mb-3">Enrolled Students</h4>
        <p class="text-muted">
            View students enrolled in your accepted reservations and their last login date.
        </p>

        <a href="EnrolledStudents.aspx" class="btn btn-primary btn-block mt-4">
            View Students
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