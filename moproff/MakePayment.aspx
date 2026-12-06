<%@ Page Title="" Language="C#" MasterPageFile="~/moprofmaster.master" AutoEventWireup="true" CodeBehind="MakePayment.aspx.cs" Inherits="moproff.MakePayment" %>

<asp:Content ID="Content1" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">

<style>
    .payment-card {
        transition: 0.3s;
        border-top: 5px solid #2878EB;
    }

    .payment-card:hover {
        transform: translateY(-4px);
        box-shadow: 0 10px 25px rgba(0, 0, 0, 0.12) !important;
    }

    .payment-icon {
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
        border-left: 5px solid #2878EB;
        padding: 18px;
        border-radius: 6px;
        margin-bottom: 25px;
    }
</style>

<div class="container-fluid py-5">
    <div class="container py-5">

        <div class="section-title text-center position-relative mb-5">
            <h6 class="d-inline-block position-relative text-secondary text-uppercase pb-2">Payment</h6>
            <h1 class="display-4">Make Payment</h1>
            <p class="text-muted">Students can complete payment after a reservation is accepted.</p>
        </div>

        <div class="row justify-content-center">
            <div class="col-lg-7">
                <div class="payment-card bg-white rounded shadow-sm p-5">

                    <div class="payment-icon">
                        <i class="fa fa-credit-card"></i>
                    </div>

                    <asp:ValidationSummary ID="ValidationSummary1" runat="server"
                        ForeColor="Red"
                        HeaderText="Please fix the following errors:"
                        CssClass="alert alert-danger" />

                    <div class="info-box">
                        <h5 class="text-primary mb-3">Reservation Details</h5>

                        <p class="mb-2">
                            <strong>Subject:</strong>
                            <asp:Label ID="lblSubject" runat="server"></asp:Label>
                        </p>

                        <p class="mb-2">
                            <strong>Tutor:</strong>
                            <asp:Label ID="lblTutor" runat="server"></asp:Label>
                        </p>

                        <p class="mb-2">
                            <strong>Schedule:</strong>
                            <asp:Label ID="lblSchedule" runat="server"></asp:Label>
                        </p>

                        <p class="mb-0">
                            <strong>Amount:</strong>
                            Rs <asp:Label ID="lblAmount" runat="server"></asp:Label>
                        </p>
                    </div>

                    <div class="form-group">
                        <label>Payment Method</label>
                        <asp:DropDownList ID="ddlPaymentMethod" runat="server" CssClass="form-control">
                            <asp:ListItem Value="0">-- Select Payment Method --</asp:ListItem>
                            <asp:ListItem Value="Cash">Cash</asp:ListItem>
                            <asp:ListItem Value="Bank Transfer">Bank Transfer</asp:ListItem>
                            <asp:ListItem Value="Juice">Juice</asp:ListItem>
                            <asp:ListItem Value="Internet Banking">Internet Banking</asp:ListItem>
                        </asp:DropDownList>

                        <asp:RequiredFieldValidator ID="rfvPaymentMethod" runat="server"
                            ControlToValidate="ddlPaymentMethod"
                            InitialValue="0"
                            ErrorMessage="Please select payment method"
                            ForeColor="Red"
                            Display="Dynamic"></asp:RequiredFieldValidator>
                    </div>

                    <div class="form-group">
                        <label>Payment Reference</label>
                        <asp:TextBox ID="txtPaymentReference" runat="server"
                            CssClass="form-control"
                            placeholder="Example: Receipt number or transaction reference"></asp:TextBox>

                        <asp:RequiredFieldValidator ID="rfvPaymentReference" runat="server"
                            ControlToValidate="txtPaymentReference"
                            ErrorMessage="Payment reference is required"
                            ForeColor="Red"
                            Display="Dynamic"></asp:RequiredFieldValidator>
                    </div>

                    <asp:Button ID="btnMakePayment" runat="server"
                        Text="Confirm Payment"
                        CssClass="btn btn-primary btn-block py-3 mt-4"
                        OnClick="btnMakePayment_Click" />

                    <a href="MyReservations.aspx" class="btn btn-secondary btn-block py-3 mt-3">
                        Back to My Reservations
                    </a>

                    <br />
                    <asp:Label ID="lblMessage" runat="server" CssClass="d-block text-center font-weight-bold"></asp:Label>

                </div>
            </div>
        </div>

    </div>
</div>

</asp:Content>