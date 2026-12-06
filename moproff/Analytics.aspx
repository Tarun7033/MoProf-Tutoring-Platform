<%@ Page Title="" Language="C#" MasterPageFile="~/moprofmaster.master" AutoEventWireup="true" CodeBehind="Analytics.aspx.cs" Inherits="moproff.Analytics" %>

<asp:Content ID="Content1" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">

<style>
    .analytics-card {
        transition: 0.3s;
        border-top: 5px solid #2878EB;
    }

    .analytics-card:hover {
        transform: translateY(-5px);
        box-shadow: 0 10px 25px rgba(0, 0, 0, 0.12) !important;
    }

    .analytics-icon {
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

    .analytics-number {
        font-size: 42px;
        font-weight: bold;
        color: #2878EB;
    }

    .chart-box {
        background-color: #f8f9fa;
        border-radius: 10px;
        padding: 25px;
        border-left: 5px solid #2878EB;
    }

    .bar-row {
        margin-bottom: 18px;
    }

    .bar-label {
        font-weight: 600;
        margin-bottom: 5px;
    }

    .bar-bg {
        background-color: #e9ecef;
        border-radius: 20px;
        overflow: hidden;
        height: 28px;
    }

    .bar-fill {
        background-color: #2878EB;
        color: white;
        height: 28px;
        line-height: 28px;
        padding-left: 10px;
        border-radius: 20px;
        min-width: 40px;
    }
</style>

<div class="container-fluid py-5">
    <div class="container py-5">

        <div class="section-title text-center position-relative mb-5">
            <h6 class="d-inline-block position-relative text-secondary text-uppercase pb-2">Analytics</h6>
            <h1 class="display-4">Admin Analytics</h1>
            <p class="text-muted">View platform statistics and system activity.</p>
            <asp:Label ID="lblMessage" runat="server" CssClass="d-block mt-3 font-weight-bold"></asp:Label>
        </div>

        <div class="row">

            <div class="col-lg-3 col-md-6 mb-4">
                <div class="analytics-card bg-white rounded shadow-sm p-4 text-center h-100">
                    <div class="analytics-icon">
                        <i class="fa fa-user-graduate"></i>
                    </div>
                    <div class="analytics-number">
                        <asp:Label ID="lblStudents" runat="server" Text="0"></asp:Label>
                    </div>
                    <h5 class="text-primary mt-2">Students</h5>
                    <p class="text-muted mb-0">Registered student accounts</p>
                </div>
            </div>

            <div class="col-lg-3 col-md-6 mb-4">
                <div class="analytics-card bg-white rounded shadow-sm p-4 text-center h-100">
                    <div class="analytics-icon">
                        <i class="fa fa-chalkboard-teacher"></i>
                    </div>
                    <div class="analytics-number">
                        <asp:Label ID="lblTutors" runat="server" Text="0"></asp:Label>
                    </div>
                    <h5 class="text-primary mt-2">Tutors</h5>
                    <p class="text-muted mb-0">Registered tutor accounts</p>
                </div>
            </div>

            <div class="col-lg-3 col-md-6 mb-4">
                <div class="analytics-card bg-white rounded shadow-sm p-4 text-center h-100">
                    <div class="analytics-icon">
                        <i class="fa fa-book"></i>
                    </div>
                    <div class="analytics-number">
                        <asp:Label ID="lblSubjects" runat="server" Text="0"></asp:Label>
                    </div>
                    <h5 class="text-primary mt-2">Subjects</h5>
                    <p class="text-muted mb-0">Subjects created by tutors</p>
                </div>
            </div>

            <div class="col-lg-3 col-md-6 mb-4">
                <div class="analytics-card bg-white rounded shadow-sm p-4 text-center h-100">
                    <div class="analytics-icon">
                        <i class="fa fa-calendar-check"></i>
                    </div>
                    <div class="analytics-number">
                        <asp:Label ID="lblReservations" runat="server" Text="0"></asp:Label>
                    </div>
                    <h5 class="text-primary mt-2">Bookings</h5>
                    <p class="text-muted mb-0">Seat reservation requests</p>
                </div>
            </div>

        </div>

        <div class="row mt-4">

            <div class="col-lg-6 mb-4">
                <div class="analytics-card bg-white rounded shadow-sm p-4 h-100">
                    <div class="analytics-icon">
                        <i class="fa fa-credit-card"></i>
                    </div>

                    <h4 class="text-primary text-center mb-3">Payment Summary</h4>

                    <p class="mb-2">
                        <strong>Total Payments:</strong>
                        <asp:Label ID="lblPayments" runat="server" Text="0"></asp:Label>
                    </p>

                    <p class="mb-2">
                        <strong>Total Revenue:</strong>
                        Rs <asp:Label ID="lblRevenue" runat="server" Text="0"></asp:Label>
                    </p>

                    <p class="mb-0">
                        <strong>Completed Payments:</strong>
                        <asp:Label ID="lblCompletedPayments" runat="server" Text="0"></asp:Label>
                    </p>
                </div>
            </div>

            <div class="col-lg-6 mb-4">
                <div class="analytics-card bg-white rounded shadow-sm p-4 h-100">
                    <div class="analytics-icon">
                        <i class="fa fa-user-check"></i>
                    </div>

                    <h4 class="text-primary text-center mb-3">Tutor Approval Summary</h4>

                    <p class="mb-2">
                        <strong>Approved Tutors:</strong>
                        <asp:Label ID="lblApprovedTutors" runat="server" Text="0"></asp:Label>
                    </p>

                    <p class="mb-2">
                        <strong>Pending Tutors:</strong>
                        <asp:Label ID="lblPendingTutors" runat="server" Text="0"></asp:Label>
                    </p>

                    <p class="mb-0">
                        <strong>Denied Tutors:</strong>
                        <asp:Label ID="lblDeniedTutors" runat="server" Text="0"></asp:Label>
                    </p>
                </div>
            </div>

        </div>

        <div class="chart-box mt-4">
            <h4 class="text-primary text-center mb-4">Booking Status Visualization</h4>

            <div class="bar-row">
                <div class="bar-label">Pending Bookings</div>
                <div class="bar-bg">
                    <div id="barPending" runat="server" class="bar-fill">
                        <asp:Label ID="lblPendingBookings" runat="server" Text="0"></asp:Label>
                    </div>
                </div>
            </div>

            <div class="bar-row">
                <div class="bar-label">Accepted Bookings</div>
                <div class="bar-bg">
                    <div id="barAccepted" runat="server" class="bar-fill">
                        <asp:Label ID="lblAcceptedBookings" runat="server" Text="0"></asp:Label>
                    </div>
                </div>
            </div>

            <div class="bar-row">
                <div class="bar-label">Rejected Bookings</div>
                <div class="bar-bg">
                    <div id="barRejected" runat="server" class="bar-fill">
                        <asp:Label ID="lblRejectedBookings" runat="server" Text="0"></asp:Label>
                    </div>
                </div>
            </div>
        </div>

        <div class="text-center mt-5">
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