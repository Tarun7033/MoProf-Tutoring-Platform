<%@ Page Title="" Language="C#" MasterPageFile="~/moprofmaster.master" AutoEventWireup="true" CodeBehind="EnrolledStudents.aspx.cs" Inherits="moproff.EnrolledStudents" %>

<asp:Content ID="Content1" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">

<style>
    .student-card {
        transition: 0.3s;
        border-top: 5px solid #2878EB;
    }

    .student-card:hover {
        transform: translateY(-5px);
        box-shadow: 0 10px 25px rgba(0, 0, 0, 0.12) !important;
    }

    .student-icon {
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

    .status-paid {
        background-color: #28a745;
        color: white;
    }

    .status-not-paid {
        background-color: #ffc107;
        color: #212529;
    }

    .payment-badge {
        padding: 8px 14px;
        border-radius: 20px;
        font-weight: 600;
        display: inline-block;
    }
</style>

<div class="container-fluid py-5">
    <div class="container py-5">

        <div class="section-title text-center position-relative mb-5">
            <h6 class="d-inline-block position-relative text-secondary text-uppercase pb-2">Enrolled Students</h6>
            <h1 class="display-4">My Enrolled Students</h1>
            <p class="text-muted">View students enrolled in your accepted subject reservations.</p>
            <asp:Label ID="lblMessage" runat="server" CssClass="d-block mt-3 font-weight-bold"></asp:Label>
        </div>

        <div class="row">
            <asp:Repeater ID="rptEnrolledStudents" runat="server">
                <ItemTemplate>
                    <div class="col-lg-4 col-md-6 mb-4">
                        <div class="student-card bg-white rounded shadow-sm h-100 p-4">

                            <div class="student-icon">
                                <i class="fa fa-user-graduate"></i>
                            </div>

                            <h4 class="text-primary text-center mb-3">
                                <%# Eval("StudentName") %>
                            </h4>

                            <div class="text-center mb-3">
                                <span class='payment-badge <%# Eval("PaymentStatus").ToString() == "Paid" ? "status-paid" : "status-not-paid" %>'>
                                    <%# Eval("PaymentStatus") %>
                                </span>
                            </div>

                            <p class="mb-2">
                                <i class="fa fa-book text-secondary mr-2"></i>
                                <strong>Subject:</strong> <%# Eval("Subject_Name") %>
                            </p>

                            <p class="mb-2">
                                <i class="fa fa-envelope text-secondary mr-2"></i>
                                <strong>Email:</strong> <%# Eval("Email") %>
                            </p>

                            <p class="mb-2">
                                <i class="fa fa-phone text-secondary mr-2"></i>
                                <strong>Phone:</strong> <%# Eval("Phone") %>
                            </p>

                            <p class="mb-2">
                                <i class="fa fa-graduation-cap text-secondary mr-2"></i>
                                <strong>Grade:</strong> <%# Eval("Grade_Name") %>
                            </p>

                            <p class="mb-2">
                                <i class="fa fa-map-marker-alt text-secondary mr-2"></i>
                                <strong>District:</strong> <%# Eval("District_Name") %>
                            </p>

                            <p class="mb-2">
                                <i class="fa fa-calendar-check text-secondary mr-2"></i>
                                <strong>Reservation:</strong> <%# Eval("Reservation_Date", "{0:dd/MM/yyyy}") %>
                            </p>

                            <p class="mb-0">
                                <i class="fa fa-sign-in-alt text-secondary mr-2"></i>
                                <strong>Last Login:</strong> <%# FormatLastLogin(Eval("Last_Login_Date")) %>
                            </p>

                        </div>
                    </div>
                </ItemTemplate>
            </asp:Repeater>
        </div>

        <div class="text-center mt-4">
            <a href="TutorDashboard.aspx" class="btn btn-secondary px-5 py-3">
                Back to Tutor Dashboard
            </a>
        </div>

    </div>
</div>

</asp:Content>