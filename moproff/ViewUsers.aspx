<%@ Page Title="" Language="C#" MasterPageFile="~/moprofmaster.master" AutoEventWireup="true" CodeBehind="ViewUsers.aspx.cs" Inherits="moproff.ViewUsers" %>

<asp:Content ID="Content1" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">

<style>
    .user-card {
        transition: 0.3s;
        border-top: 5px solid #2878EB;
    }

    .user-card:hover {
        transform: translateY(-5px);
        box-shadow: 0 10px 25px rgba(0, 0, 0, 0.12) !important;
    }

    .user-icon {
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

    .status-active {
        background-color: #28a745;
        color: white;
    }

    .status-frozen {
        background-color: #dc3545;
        color: white;
    }

    .status-badge {
        padding: 8px 14px;
        border-radius: 20px;
        font-weight: 600;
        display: inline-block;
        margin-left: 5px;
    }

    .search-card {
        transition: 0.3s;
        border-top: 5px solid #2878EB;
    }

    .search-card:hover {
        box-shadow: 0 10px 25px rgba(0, 0, 0, 0.10) !important;
    }
</style>

<div class="container-fluid py-5">
    <div class="container py-5">

        <div class="section-title text-center position-relative mb-5">
            <h6 class="d-inline-block position-relative text-secondary text-uppercase pb-2"></h6>
            <h1 class="display-4">Manage Users</h1>
            <p class="text-muted">Admin can view, search, freeze and unfreeze student and tutor accounts.</p>
            <asp:Label ID="lblMessage" runat="server" CssClass="d-block mt-3 font-weight-bold"></asp:Label>
        </div>

        <div class="search-card bg-white rounded shadow-sm p-4 mb-5">
            <div class="row align-items-end">

                <div class="col-lg-8 col-md-7 mb-3">
                    <label>Search User</label>
                    <asp:TextBox ID="txtSearch" runat="server"
                        CssClass="form-control"
                        placeholder="Search by name, email, district or role"></asp:TextBox>
                </div>

                <div class="col-lg-2 col-md-3 mb-3">
                    <asp:Button ID="btnSearch" runat="server"
                        Text="Search"
                        CssClass="btn btn-primary btn-block"
                        OnClick="btnSearch_Click" />
                </div>

                <div class="col-lg-2 col-md-2 mb-3">
                    <asp:Button ID="btnShowAll" runat="server"
                        Text="Show All"
                        CssClass="btn btn-secondary btn-block"
                        CausesValidation="false"
                        OnClick="btnShowAll_Click" />
                </div>

            </div>
        </div>

        <div class="row">
            <asp:Repeater ID="rptUsers" runat="server" OnItemCommand="rptUsers_ItemCommand">
                <ItemTemplate>
                    <div class="col-lg-4 col-md-6 mb-4">
                        <div class="user-card bg-white rounded shadow-sm h-100 p-4">

                            <div class="user-icon">
                                <i class='<%# Eval("UserType").ToString() == "Student" ? "fa fa-user-graduate" : "fa fa-chalkboard-teacher" %>'></i>
                            </div>

                            <h4 class="text-primary text-center mb-3">
                                <%# Eval("Full_Name") %>
                            </h4>

                            <div class="text-center mb-3">
                                <span class="badge badge-info px-3 py-2">
                                    <%# Eval("UserType") %>
                                </span>

                                <span class='status-badge <%# Convert.ToBoolean(Eval("Is_Frozen")) ? "status-frozen" : "status-active" %>'>
                                    <%# Convert.ToBoolean(Eval("Is_Frozen")) ? "Frozen" : "Active" %>
                                </span>
                            </div>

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
                                <i class="fa fa-calendar text-secondary mr-2"></i>
                                <strong>Registered:</strong> <%# Eval("Registration_Date", "{0:dd/MM/yyyy}") %>
                            </p>

                            <hr />

                            <asp:LinkButton ID="btnFreeze" runat="server"
                                Text="Freeze Account"
                                CssClass="btn btn-danger btn-block mb-2"
                                CommandName="FreezeUser"
                                CommandArgument='<%# Eval("UserType") + "|" + Eval("User_Id") %>'
                                Visible='<%# Convert.ToBoolean(Eval("Is_Frozen")) == false %>'
                                CausesValidation="false"
                                OnClientClick="return confirm('Are you sure you want to freeze this account?');">
                            </asp:LinkButton>

                            <asp:LinkButton ID="btnUnfreeze" runat="server"
                                Text="Unfreeze Account"
                                CssClass="btn btn-success btn-block"
                                CommandName="UnfreezeUser"
                                CommandArgument='<%# Eval("UserType") + "|" + Eval("User_Id") %>'
                                Visible='<%# Convert.ToBoolean(Eval("Is_Frozen")) == true %>'
                                CausesValidation="false"
                                OnClientClick="return confirm('Are you sure you want to unfreeze this account?');">
                            </asp:LinkButton>

                        </div>
                    </div>
                </ItemTemplate>
            </asp:Repeater>
        </div>

        <div class="text-center mt-4">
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
