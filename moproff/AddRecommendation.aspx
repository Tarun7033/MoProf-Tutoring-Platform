<%@ Page Title="" Language="C#" MasterPageFile="~/moprofmaster.master" AutoEventWireup="true" CodeBehind="AddRecommendation.aspx.cs" Inherits="moproff.AddRecommendation" %>

<asp:Content ID="Content1" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">

<style>
    .recommendation-card {
        transition: 0.3s;
        border-top: 5px solid #2878EB;
    }

    .recommendation-card:hover {
        box-shadow: 0 10px 25px rgba(0, 0, 0, 0.12) !important;
    }

    .recommendation-icon {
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

    .small-heading {
        font-weight: 600;
        color: #2878EB;
        margin-top: 25px;
        margin-bottom: 15px;
        border-bottom: 1px solid #ddd;
        padding-bottom: 8px;
    }
</style>

<div class="container-fluid py-5">
    <div class="container py-5">

        <div class="section-title text-center position-relative mb-5">
            <h6 class="d-inline-block position-relative text-secondary text-uppercase pb-2">Recommendation</h6>
            <h1 class="display-4">Add Tutor Recommendation</h1>
            <p class="text-muted">Students can rate and recommend tutors.</p>
        </div>

        <div class="row justify-content-center">
            <div class="col-lg-8">
                <div class="recommendation-card bg-white rounded shadow-sm p-5">

                    <div class="recommendation-icon">
                        <i class="fa fa-star"></i>
                    </div>

                    <asp:ValidationSummary ID="ValidationSummary1" runat="server"
                        ForeColor="Red"
                        HeaderText="Please fix the following errors:"
                        CssClass="alert alert-danger" />

                    <h5 class="small-heading">Recommendation Details</h5>

                    <div class="form-group">
                        <label>Select Tutor</label>
                        <asp:DropDownList ID="ddlTutor" runat="server" CssClass="form-control"></asp:DropDownList>

                        <asp:RequiredFieldValidator ID="rfvTutor" runat="server"
                            ControlToValidate="ddlTutor"
                            InitialValue="0"
                            ErrorMessage="Please select a tutor"
                            ForeColor="Red"
                            Display="Dynamic"></asp:RequiredFieldValidator>
                    </div>

                    <div class="form-group">
                        <label>Rating</label>
                        <asp:DropDownList ID="ddlRating" runat="server" CssClass="form-control">
                            <asp:ListItem Value="0">-- Select Rating --</asp:ListItem>
                            <asp:ListItem Value="1">1 - Poor</asp:ListItem>
                            <asp:ListItem Value="2">2 - Fair</asp:ListItem>
                            <asp:ListItem Value="3">3 - Good</asp:ListItem>
                            <asp:ListItem Value="4">4 - Very Good</asp:ListItem>
                            <asp:ListItem Value="5">5 - Excellent</asp:ListItem>
                        </asp:DropDownList>

                        <asp:RequiredFieldValidator ID="rfvRating" runat="server"
                            ControlToValidate="ddlRating"
                            InitialValue="0"
                            ErrorMessage="Please select a rating"
                            ForeColor="Red"
                            Display="Dynamic"></asp:RequiredFieldValidator>
                    </div>

                    <div class="form-group">
                        <label>Testimonial</label>
                        <asp:TextBox ID="txtTestimonial" runat="server"
                            CssClass="form-control"
                            TextMode="MultiLine"
                            Rows="5"
                            MaxLength="500"
                            placeholder="Write your recommendation"></asp:TextBox>

                        <asp:RequiredFieldValidator ID="rfvTestimonial" runat="server"
                            ControlToValidate="txtTestimonial"
                            ErrorMessage="Testimonial is required"
                            ForeColor="Red"
                            Display="Dynamic"></asp:RequiredFieldValidator>
                    </div>

                    <asp:Button ID="btnAddRecommendation" runat="server"
                        Text="Submit Recommendation"
                        CssClass="btn btn-primary btn-block py-3 mt-4"
                        OnClick="btnAddRecommendation_Click" />

                    <a href="StudentDashboard.aspx" class="btn btn-secondary btn-block py-3 mt-3">
                        Back to Student Dashboard
                    </a>

                    <br />
                    <asp:Label ID="lblMessage" runat="server" CssClass="d-block text-center font-weight-bold"></asp:Label>

                </div>
            </div>
        </div>

    </div>
</div>

</asp:Content>