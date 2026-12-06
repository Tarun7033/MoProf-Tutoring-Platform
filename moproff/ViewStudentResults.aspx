<%@ Page Title="" Language="C#" MasterPageFile="~/moprofmaster.master" AutoEventWireup="true" CodeBehind="ViewStudentResults.aspx.cs" Inherits="moproff.ViewStudentResults" %>

<asp:Content ID="Content1" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">

<style>
    .result-card {
        transition: 0.3s;
        border-top: 5px solid #2878EB;
    }

    .result-card:hover {
        transform: translateY(-5px);
        box-shadow: 0 10px 25px rgba(0, 0, 0, 0.12) !important;
    }

    .result-icon {
        width: 60px;
        height: 60px;
        border-radius: 50%;
        background-color: #2878EB;
        color: white;
        display: flex;
        align-items: center;
        justify-content: center;
        font-size: 26px;
        margin: 0 auto 20px auto;
    }
</style>

<div class="container-fluid py-5">
    <div class="container py-5">

        <div class="section-title text-center position-relative mb-5">
            <h6 class="d-inline-block position-relative text-secondary text-uppercase pb-2">Student Results</h6>
            <h1 class="display-4">Uploaded Student Results</h1>
            <p class="text-muted">Tutors can view student academic results uploaded during registration.</p>
            <asp:Label ID="lblMessage" runat="server" CssClass="d-block mt-3"></asp:Label>
        </div>

        <div class="row">
            <asp:Repeater ID="rptStudentResults" runat="server">
                <ItemTemplate>
                    <div class="col-lg-4 col-md-6 mb-4">
                        <div class="result-card bg-white rounded shadow-sm h-100 p-4">

                            <div class="result-icon">
                                <i class="fa fa-file-alt"></i>
                            </div>

                            <h4 class="text-primary text-center mb-3">
                                <%# Eval("Full_Name") %>
                            </h4>

                            <p class="mb-2">
                                <i class="fa fa-envelope text-secondary mr-2"></i>
                                <strong>Email:</strong> <%# Eval("Email") %>
                            </p>

                            <p class="mb-2">
                                <i class="fa fa-phone text-secondary mr-2"></i>
                                <strong>Phone:</strong> <%# Eval("Phone") %>
                            </p>

                            <p class="mb-2">
                                <i class="fa fa-map-marker-alt text-secondary mr-2"></i>
                                <strong>District:</strong> <%# Eval("District_Name") %>
                            </p>

                            <p class="mb-2">
                                <i class="fa fa-graduation-cap text-secondary mr-2"></i>
                                <strong>Grade:</strong> <%# Eval("Grade_Name") %>
                            </p>

                            <hr />

                            <p class="mb-2">
                                <strong>Qualification:</strong> <%# Eval("Qualification") %>
                            </p>

                            <p class="mb-2">
                                <strong>Year:</strong> <%# Eval("Year") %>
                            </p>

                            <p class="mb-3">
                                <strong>Uploaded File:</strong><br />
                                <span class="badge badge-secondary">
                                    <%# Eval("ResultUpload") %>
                                </span>
                            </p>

                            <a href='<%# "Uploads/Results/" + Eval("ResultUpload") %>' 
                               target="_blank" 
                               class="btn btn-primary btn-block">
                                View Result
                            </a>

                        </div>
                    </div>
                </ItemTemplate>
            </asp:Repeater>
        </div>

    </div>
</div>

</asp:Content>