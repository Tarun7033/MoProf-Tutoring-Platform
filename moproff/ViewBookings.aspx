<%@ Page Title="" Language="C#" MasterPageFile="~/moprofmaster.master" AutoEventWireup="true" CodeBehind="ViewBookings.aspx.cs" Inherits="moproff.ViewBookings" %>

<asp:Content ID="Content1" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">

<style>
    .booking-card {
        transition: 0.3s;
        border-top: 5px solid #2878EB;
    }

    .booking-card:hover {
        transform: translateY(-5px);
        box-shadow: 0 10px 25px rgba(0, 0, 0, 0.12) !important;
    }

    .booking-icon {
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
</style>

<div class="container-fluid py-5">
    <div class="container py-5">

        <div class="section-title text-center position-relative mb-5">
            <h6 class="d-inline-block position-relative text-secondary text-uppercase pb-2">Bookings</h6>
            <h1 class="display-4">Student Booking Requests</h1>
            <p class="text-muted">Tutors can accept or reject student seat reservations.</p>
            <asp:Label ID="lblMessage" runat="server" CssClass="d-block mt-3 font-weight-bold"></asp:Label>
        </div>

        <div class="row">
            <asp:Repeater ID="rptBookings" runat="server" OnItemCommand="rptBookings_ItemCommand">
                <ItemTemplate>
                    <div class="col-lg-4 col-md-6 mb-4">
                        <div class="booking-card bg-white rounded shadow-sm h-100 p-4">

                            <div class="booking-icon">
                                <i class="fa fa-calendar-check"></i>
                            </div>

                            <h4 class="text-primary text-center mb-3">
                                <%# Eval("Subject_Name") %>
                            </h4>

                            <div class="text-center mb-3">
                                <span class="badge badge-warning">
                                    <%# Eval("Reservation_Status") %>
                                </span>
                            </div>

                            <p class="mb-2">
                                <i class="fa fa-user text-secondary mr-2"></i>
                                <strong>Student:</strong> <%# Eval("StudentName") %>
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
                                <i class="fa fa-calendar text-secondary mr-2"></i>
                                <strong>Reserved On:</strong> <%# Eval("Reservation_Date", "{0:dd/MM/yyyy}") %>
                            </p>

                            <hr />

                            <asp:LinkButton ID="btnAccept" runat="server"
                                Text="Accept"
                                CssClass="btn btn-success btn-block mb-2"
                                CommandName="AcceptBooking"
                                CommandArgument='<%# Eval("Reservation_Id") %>'
                                CausesValidation="false">
                            </asp:LinkButton>

                            <asp:LinkButton ID="btnReject" runat="server"
                                Text="Reject"
                                CssClass="btn btn-danger btn-block"
                                CommandName="RejectBooking"
                                CommandArgument='<%# Eval("Reservation_Id") %>'
                                CausesValidation="false"
                                OnClientClick="return confirm('Are you sure you want to reject this booking?');">
                            </asp:LinkButton>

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