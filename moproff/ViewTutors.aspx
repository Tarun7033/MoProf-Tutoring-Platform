<%@ Page Title="" Language="C#" MasterPageFile="~/moprofmaster.master" AutoEventWireup="true" CodeBehind="ViewTutors.aspx.cs" Inherits="moproff.ViewTutors" %>

<asp:Content ID="Content1" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">

<style>
    .tutor-card {
        transition: 0.3s;
        border-top: 5px solid #2878EB;
    }

    .tutor-card:hover {
        transform: translateY(-6px);
        box-shadow: 0 12px 28px rgba(0, 0, 0, 0.15) !important;
    }

    .tutor-icon {
        width: 70px;
        height: 70px;
        border-radius: 50%;
        background-color: #2878EB;
        color: white;
        display: flex;
        align-items: center;
        justify-content: center;
        font-size: 32px;
        margin: 0 auto 20px auto;
    }

    .search-card {
        transition: 0.3s;
        border-top: 5px solid #2878EB;
    }

    .search-card:hover {
        box-shadow: 0 10px 25px rgba(0, 0, 0, 0.10) !important;
    }

    .info-row {
        text-align: left;
        margin-bottom: 10px;
    }

    .info-row i {
        width: 22px;
    }

    .status-badge {
        padding: 8px 14px;
        border-radius: 20px;
        font-weight: 600;
        display: inline-block;
    }

    .btn-card {
        transition: 0.3s;
    }

    .btn-card:hover {
        transform: translateY(-3px);
        box-shadow: 0 8px 18px rgba(0, 0, 0, 0.15);
    }
</style>

<div class="container-fluid py-5">
    <div class="container py-5">

        <div class="section-title text-center position-relative mb-5">
            <h6 class="d-inline-block position-relative text-secondary text-uppercase pb-2">Tutors</h6>
            <h1 class="display-4">Find Private Tutors</h1>
            <p class="text-muted">
                Browse approved and available tutors based on name, qualification, skills and district.
            </p>
        </div>

        <div class="row justify-content-center mb-5">
            <div class="col-lg-9">
                <div class="search-card bg-white rounded shadow-sm p-4">

                    <div class="row align-items-end">

                        <div class="col-lg-8 col-md-7 mb-3">
                            <label>Search Tutor</label>
                            <asp:TextBox ID="txtSearchTutor" runat="server"
                                CssClass="form-control"
                                Style="padding: 25px 20px;"
                                placeholder="Search tutor by name">
                            </asp:TextBox>

                            <asp:RequiredFieldValidator ID="rfvSearchTutor" runat="server"
                                ControlToValidate="txtSearchTutor"
                                ErrorMessage="Please enter tutor name"
                                ForeColor="Red"
                                Display="Dynamic"
                                ValidationGroup="TutorSearch">
                            </asp:RequiredFieldValidator>
                        </div>

                        <div class="col-lg-2 col-md-3 mb-3">
                            <asp:Button ID="btnSearchTutor" runat="server"
                                Text="Search"
                                CssClass="btn btn-primary btn-block py-3"
                                OnClick="btnSearchTutor_Click"
                                ValidationGroup="TutorSearch" />
                        </div>

                        <div class="col-lg-2 col-md-2 mb-3">
                            <asp:Button ID="btnShowAll" runat="server"
                                Text="Show All"
                                CssClass="btn btn-secondary btn-block py-3"
                                OnClick="btnShowAll_Click"
                                CausesValidation="false" />
                        </div>

                    </div>

                </div>
            </div>
        </div>

        <div class="text-center mb-5">
            <asp:Label ID="lblMessage" runat="server" CssClass="font-weight-bold"></asp:Label>
        </div>

        <div class="row">
            <asp:Repeater ID="rptTutors" runat="server">
                <ItemTemplate>
                    <div class="col-lg-4 col-md-6 mb-4">
                        <div class="tutor-card bg-white rounded shadow-sm h-100 p-4 text-center">

                            <div class="tutor-icon">
                                <i class="fa fa-chalkboard-teacher"></i>
                            </div>

                            <h4 class="text-primary mb-3">
                                <%# Eval("Full_Name") %>
                            </h4>

                            <div class="mb-3">
                                <span class="status-badge badge-success">
                                    <%# Eval("Availability_Status") %>
                                </span>
                            </div>

                            <div class="info-row">
                                <i class="fa fa-envelope text-secondary mr-2"></i>
                                <strong>Email:</strong> <%# Eval("Email") %>
                            </div>

                            <div class="info-row">
                                <i class="fa fa-phone text-secondary mr-2"></i>
                                <strong>Phone:</strong> <%# Eval("Phone") %>
                            </div>

                            <div class="info-row">
                                <i class="fa fa-graduation-cap text-secondary mr-2"></i>
                                <strong>Qualification:</strong> <%# Eval("Qualification") %>
                            </div>

                            <div class="info-row">
                                <i class="fa fa-tools text-secondary mr-2"></i>
                                <strong>Skills:</strong> <%# Eval("Skills") %>
                            </div>

                            <div class="info-row">
                                <i class="fa fa-briefcase text-secondary mr-2"></i>
                                <strong>Experience:</strong> <%# Eval("Experience_Years") %> years
                            </div>

                            <div class="info-row">
                                <i class="fa fa-map-marker-alt text-secondary mr-2"></i>
                                <strong>District:</strong> <%# Eval("District_Name") %>
                            </div>

                            <div class="info-row">
                                <i class="fa fa-calendar text-secondary mr-2"></i>
                                <strong>Registered:</strong> <%# Eval("Registration_Date", "{0:dd/MM/yyyy}") %>
                            </div>

                            <hr />

                            <a href="default.aspx" class="btn btn-primary btn-block btn-card">
                                <i class="fa fa-book mr-2"></i>
                                View Subjects
                            </a>

                        </div>
                    </div>
                </ItemTemplate>
            </asp:Repeater>
        </div>

    </div>
</div>

</asp:Content>