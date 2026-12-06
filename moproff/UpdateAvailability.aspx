<%@ Page Title="" Language="C#" MasterPageFile="~/moprofmaster.master" AutoEventWireup="true" CodeBehind="UpdateAvailability.aspx.cs" Inherits="moproff.UpdateAvailability" %>

<asp:Content ID="Content1" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">

<style>
    .availability-card {
        transition: 0.3s;
        border-top: 5px solid #2878EB;
    }

    .availability-card:hover {
        box-shadow: 0 10px 25px rgba(0, 0, 0, 0.12) !important;
    }

    .availability-icon {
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
</style>

<div class="container-fluid py-5">
    <div class="container py-5">

        <div class="section-title text-center position-relative mb-5">
            <h6 class="d-inline-block position-relative text-secondary text-uppercase pb-2">Availability</h6>
            <h1 class="display-4">Update Tutor Availability</h1>
            <p class="text-muted">Tutors can mark their account as available or unavailable.</p>
        </div>

        <div class="row justify-content-center">
            <div class="col-lg-7">
                <div class="availability-card bg-white rounded shadow-sm p-5 text-center">

                    <div class="availability-icon">
                        <i class="fa fa-toggle-on"></i>
                    </div>

                    <h4 class="text-primary mb-3">Current Status</h4>

                    <asp:Label ID="lblCurrentStatus" runat="server" CssClass="d-block font-weight-bold mb-4"></asp:Label>

                    <div class="form-group text-left">
                        <label>Choose Availability Status</label>
                        <asp:DropDownList ID="ddlAvailabilityStatus" runat="server" CssClass="form-control">
                            <asp:ListItem Value="Available">Available</asp:ListItem>
                            <asp:ListItem Value="Unavailable">Unavailable</asp:ListItem>
                        </asp:DropDownList>
                    </div>

                    <asp:Button ID="btnUpdateStatus" runat="server"
                        Text="Update Status"
                        CssClass="btn btn-primary btn-block py-3 mt-4"
                        OnClick="btnUpdateStatus_Click" />

                    <a href="TutorDashboard.aspx" class="btn btn-secondary btn-block py-3 mt-3">
                        Back to Tutor Dashboard
                    </a>

                    <br />
                    <asp:Label ID="lblMessage" runat="server" CssClass="d-block font-weight-bold"></asp:Label>

                </div>
            </div>
        </div>

    </div>
</div>

</asp:Content>