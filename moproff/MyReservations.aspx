<%@ Page Title="" Language="C#" MasterPageFile="~/moprofmaster.master" AutoEventWireup="true" CodeBehind="MyReservations.aspx.cs" Inherits="moproff.MyReservations" %>

<asp:Content ID="Content1" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">

<style>
    .reservation-card {
        transition: 0.3s;
        border-top: 5px solid #2878EB;
    }

    .reservation-card:hover {
        transform: translateY(-5px);
        box-shadow: 0 10px 25px rgba(0, 0, 0, 0.12) !important;
    }

    .reservation-icon {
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

    .status-accepted {
        background-color: #28a745;
        color: white;
    }

    .status-rejected {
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
            <h6 class="d-inline-block position-relative text-secondary text-uppercase pb-2">My Reservations</h6>
            <h1 class="display-4">My Booking Status</h1>
            <p class="text-muted">View the status of your reserved subjects.</p>
            <asp:Label ID="lblMessage" runat="server" CssClass="d-block mt-3 font-weight-bold"></asp:Label>
        </div>

        <div class="row">
            <asp:Repeater ID="rptMyReservations" runat="server">
                <ItemTemplate>
                    <div class="col-lg-4 col-md-6 mb-4">
                        <div class="reservation-card bg-white rounded shadow-sm h-100 p-4">

                            <div class="reservation-icon">
                                <i class="fa fa-calendar-check"></i>
                            </div>

                            <h4 class="text-primary text-center mb-3">
                                <%# Eval("Subject_Name") %>
                            </h4>

                            <div class="text-center mb-4">
                                <span class='status-badge <%# GetStatusClass(Eval("Reservation_Status").ToString()) %>'>
                                    <%# Eval("Reservation_Status") %>
                                </span>
                            </div>

                            <p class="mb-2">
                                <i class="fa fa-user-tie text-secondary mr-2"></i>
                                <strong>Tutor:</strong> <%# Eval("TutorName") %>
                            </p>

                            <p class="mb-2">
                                <i class="fa fa-layer-group text-secondary mr-2"></i>
                                <strong>Category:</strong> <%# Eval("Category_Name") %>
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
                                <strong>Schedule:</strong> <%# Eval("Schedule") %>
                            </p>

                            <p class="mb-2">
                                <i class="fa fa-money-bill text-secondary mr-2"></i>
                                <strong>Fees:</strong> Rs <%# Eval("Fees") %>
                            </p>

                            <p class="mb-0">
                                <i class="fa fa-clock text-secondary mr-2"></i>
                                <strong>Reserved On:</strong> <%# Eval("Reservation_Date", "{0:dd/MM/yyyy}") %>
                            </p>

                            <hr />

                            <asp:Panel ID="pnlPayment" runat="server"
                                Visible='<%# Eval("Reservation_Status").ToString() == "Accepted" %>'>

                                <a href='MakePayment.aspx?id=<%# Eval("Reservation_Id") %>'
                                    class="btn btn-success btn-block mt-3">
                                    Make Payment
                                </a>

                            </asp:Panel>

                        </div>
                    </div>
                </ItemTemplate>
            </asp:Repeater>
        </div>

        <div class="text-center mt-4">
            <a href="StudentDashboard.aspx" class="btn btn-secondary px-5 py-3">
                Back to Student Dashboard
            </a>
        </div>

    </div>
</div>

</asp:Content>