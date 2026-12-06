<%@ Page Title="" Language="C#" MasterPageFile="~/moprofmaster.master" AutoEventWireup="true" CodeBehind="ReserveSeat.aspx.cs" Inherits="moproff.ReserveSeat" %>

<asp:Content ID="Content1" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">

<style>
    .reserve-card {
        transition: 0.3s;
        border-top: 5px solid #2878EB;
    }

    .reserve-card:hover {
        box-shadow: 0 10px 25px rgba(0, 0, 0, 0.12) !important;
    }

    .reserve-icon {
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

    .info-box {
        background-color: #f8f9fa;
        border-radius: 8px;
        padding: 15px;
        margin-bottom: 15px;
    }
</style>

<div class="container-fluid py-5">
    <div class="container py-5">

        <div class="section-title text-center position-relative mb-5">
            <h6 class="d-inline-block position-relative text-secondary text-uppercase pb-2">F21 Reservation</h6>
            <h1 class="display-4">Reserve a Seat</h1>
            <p class="text-muted">Students can reserve a seat for an available subject.</p>
        </div>

        <div class="row justify-content-center">
            <div class="col-lg-8">
                <div class="reserve-card bg-white rounded shadow-sm p-5">

                    <div class="reserve-icon">
                        <i class="fa fa-calendar-check"></i>
                    </div>

                    <h3 class="text-primary text-center mb-4">
                        <asp:Label ID="lblSubjectName" runat="server"></asp:Label>
                    </h3>

                    <div class="info-box">
                        <p class="mb-2">
                            <strong>Tutor:</strong>
                            <asp:Label ID="lblTutor" runat="server"></asp:Label>
                        </p>

                        <p class="mb-2">
                            <strong>Category:</strong>
                            <asp:Label ID="lblCategory" runat="server"></asp:Label>
                        </p>

                        <p class="mb-2">
                            <strong>Grade:</strong>
                            <asp:Label ID="lblGrade" runat="server"></asp:Label>
                        </p>

                        <p class="mb-2">
                            <strong>District:</strong>
                            <asp:Label ID="lblDistrict" runat="server"></asp:Label>
                        </p>

                        <p class="mb-2">
                            <strong>Schedule:</strong>
                            <asp:Label ID="lblSchedule" runat="server"></asp:Label>
                        </p>

                        <p class="mb-2">
                            <strong>Fees:</strong> Rs
                            <asp:Label ID="lblFees" runat="server"></asp:Label>
                        </p>

                        <p class="mb-0">
                            <strong>Availability:</strong>
                            <asp:Label ID="lblAvailability" runat="server"></asp:Label>
                        </p>
                    </div>

                    <asp:Button ID="btnReserve" runat="server"
                        Text="Confirm Reservation"
                        CssClass="btn btn-primary btn-block py-3 mt-4"
                        OnClick="btnReserve_Click" />

                    <a href="default.aspx" class="btn btn-secondary btn-block py-3 mt-3">
                        Back to Subjects
                    </a>

                    <br />
                    <asp:Label ID="lblMessage" runat="server" CssClass="d-block text-center font-weight-bold"></asp:Label>

                </div>
            </div>
        </div>

    </div>
</div>

</asp:Content>