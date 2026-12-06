<%@ Page Title="" Language="C#" MasterPageFile="~/moprofmaster.master" AutoEventWireup="true" CodeBehind="ManageData.aspx.cs" Inherits="moproff.ManageData" %>

<asp:Content ID="Content1" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">

<style>
    .data-card {
        transition: 0.3s;
        border-top: 5px solid #2878EB;
    }

    .data-card:hover {
        transform: translateY(-5px);
        box-shadow: 0 10px 25px rgba(0, 0, 0, 0.12) !important;
    }

    .data-icon {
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
        margin-top: 20px;
        margin-bottom: 15px;
        border-bottom: 1px solid #ddd;
        padding-bottom: 8px;
    }
</style>

<div class="container-fluid py-5">
    <div class="container py-5">

        <div class="section-title text-center position-relative mb-5">
            <h6 class="d-inline-block position-relative text-secondary text-uppercase pb-2">Admin Data</h6>
            <h1 class="display-4">Manage Category, Grade and District</h1>
            <p class="text-muted">Admin can add and update subject categories, grade levels and districts.</p>
            <asp:Label ID="lblMessage" runat="server" CssClass="d-block mt-3 font-weight-bold"></asp:Label>
        </div>

        <div class="row">

            <!-- Category Card -->
            <div class="col-lg-4 col-md-6 mb-4">
                <div class="data-card bg-white rounded shadow-sm h-100 p-4">

                    <div class="data-icon">
                        <i class="fa fa-layer-group"></i>
                    </div>

                    <h4 class="text-primary text-center mb-3">Manage Categories</h4>

                    <h6 class="small-heading">Add Category</h6>

                    <div class="form-group">
                        <label>New Category Name</label>
                        <asp:TextBox ID="txtNewCategory" runat="server" CssClass="form-control" placeholder="Example: Science"></asp:TextBox>

                        <asp:RequiredFieldValidator ID="rfvNewCategory" runat="server"
                            ControlToValidate="txtNewCategory"
                            ErrorMessage="Category name is required"
                            ForeColor="Red"
                            Display="Dynamic"
                            ValidationGroup="AddCategory"></asp:RequiredFieldValidator>
                    </div>

                    <asp:Button ID="btnAddCategory" runat="server"
                        Text="Add Category"
                        CssClass="btn btn-primary btn-block"
                        ValidationGroup="AddCategory"
                        OnClick="btnAddCategory_Click" />

                    <h6 class="small-heading">Update Category</h6>

                    <div class="form-group">
                        <label>Select Category</label>
                        <asp:DropDownList ID="ddlCategory" runat="server"
                            CssClass="form-control"
                            AutoPostBack="true"
                            OnSelectedIndexChanged="ddlCategory_SelectedIndexChanged">
                        </asp:DropDownList>
                    </div>

                    <div class="form-group">
                        <label>Updated Category Name</label>
                        <asp:TextBox ID="txtUpdateCategory" runat="server" CssClass="form-control"></asp:TextBox>

                        <asp:RequiredFieldValidator ID="rfvUpdateCategory" runat="server"
                            ControlToValidate="txtUpdateCategory"
                            ErrorMessage="Updated category name is required"
                            ForeColor="Red"
                            Display="Dynamic"
                            ValidationGroup="UpdateCategory"></asp:RequiredFieldValidator>
                    </div>

                    <asp:Button ID="btnUpdateCategory" runat="server"
                        Text="Update Category"
                        CssClass="btn btn-secondary btn-block"
                        ValidationGroup="UpdateCategory"
                        OnClick="btnUpdateCategory_Click" />
                    <asp:Button ID="btnDeleteCategory" runat="server"
                     Text="Delete Category"
                     CssClass="btn btn-danger btn-block mt-2"
                     CausesValidation="false"
                     OnClick="btnDeleteCategory_Click"
                     OnClientClick="return confirm('Are you sure you want to delete this category?');" />
                </div>
            </div>

            <!-- Grade Card -->
            <div class="col-lg-4 col-md-6 mb-4">
                <div class="data-card bg-white rounded shadow-sm h-100 p-4">

                    <div class="data-icon">
                        <i class="fa fa-graduation-cap"></i>
                    </div>

                    <h4 class="text-primary text-center mb-3">Manage Grades</h4>

                    <h6 class="small-heading">Add Grade</h6>

                    <div class="form-group">
                        <label>New Grade Name</label>
                        <asp:TextBox ID="txtNewGrade" runat="server" CssClass="form-control" placeholder="Example: Grade 12"></asp:TextBox>

                        <asp:RequiredFieldValidator ID="rfvNewGrade" runat="server"
                            ControlToValidate="txtNewGrade"
                            ErrorMessage="Grade name is required"
                            ForeColor="Red"
                            Display="Dynamic"
                            ValidationGroup="AddGrade"></asp:RequiredFieldValidator>
                    </div>

                    <asp:Button ID="btnAddGrade" runat="server"
                        Text="Add Grade"
                        CssClass="btn btn-primary btn-block"
                        ValidationGroup="AddGrade"
                        OnClick="btnAddGrade_Click" />

                    <h6 class="small-heading">Update Grade</h6>

                    <div class="form-group">
                        <label>Select Grade</label>
                        <asp:DropDownList ID="ddlGrade" runat="server"
                            CssClass="form-control"
                            AutoPostBack="true"
                            OnSelectedIndexChanged="ddlGrade_SelectedIndexChanged">
                        </asp:DropDownList>
                    </div>

                    <div class="form-group">
                        <label>Updated Grade Name</label>
                        <asp:TextBox ID="txtUpdateGrade" runat="server" CssClass="form-control"></asp:TextBox>

                        <asp:RequiredFieldValidator ID="rfvUpdateGrade" runat="server"
                            ControlToValidate="txtUpdateGrade"
                            ErrorMessage="Updated grade name is required"
                            ForeColor="Red"
                            Display="Dynamic"
                            ValidationGroup="UpdateGrade"></asp:RequiredFieldValidator>
                    </div>

                    <asp:Button ID="btnUpdateGrade" runat="server"
                        Text="Update Grade"
                        CssClass="btn btn-secondary btn-block"
                        ValidationGroup="UpdateGrade"
                        OnClick="btnUpdateGrade_Click" />

                    <asp:Button ID="btnDeleteGrade" runat="server"
                    Text="Delete Grade"
                    CssClass="btn btn-danger btn-block mt-2"
                    CausesValidation="false"
                    OnClick="btnDeleteGrade_Click"
                    OnClientClick="return confirm('Are you sure you want to delete this grade?');" />

                </div>
            </div>

            <!-- District Card -->
            <div class="col-lg-4 col-md-6 mb-4">
                <div class="data-card bg-white rounded shadow-sm h-100 p-4">

                    <div class="data-icon">
                        <i class="fa fa-map-marker-alt"></i>
                    </div>

                    <h4 class="text-primary text-center mb-3">Manage Districts</h4>

                    <h6 class="small-heading">Add District</h6>

                    <div class="form-group">
                        <label>New District Name</label>
                        <asp:TextBox ID="txtNewDistrict" runat="server" CssClass="form-control" placeholder="Example: Moka"></asp:TextBox>

                        <asp:RequiredFieldValidator ID="rfvNewDistrict" runat="server"
                            ControlToValidate="txtNewDistrict"
                            ErrorMessage="District name is required"
                            ForeColor="Red"
                            Display="Dynamic"
                            ValidationGroup="AddDistrict"></asp:RequiredFieldValidator>
                    </div>

                    <asp:Button ID="btnAddDistrict" runat="server"
                        Text="Add District"
                        CssClass="btn btn-primary btn-block"
                        ValidationGroup="AddDistrict"
                        OnClick="btnAddDistrict_Click" />

                    <h6 class="small-heading">Update District</h6>

                    <div class="form-group">
                        <label>Select District</label>
                        <asp:DropDownList ID="ddlDistrict" runat="server"
                            CssClass="form-control"
                            AutoPostBack="true"
                            OnSelectedIndexChanged="ddlDistrict_SelectedIndexChanged">
                        </asp:DropDownList>
                    </div>

                    <div class="form-group">
                        <label>Updated District Name</label>
                        <asp:TextBox ID="txtUpdateDistrict" runat="server" CssClass="form-control"></asp:TextBox>

                        <asp:RequiredFieldValidator ID="rfvUpdateDistrict" runat="server"
                            ControlToValidate="txtUpdateDistrict"
                            ErrorMessage="Updated district name is required"
                            ForeColor="Red"
                            Display="Dynamic"
                            ValidationGroup="UpdateDistrict"></asp:RequiredFieldValidator>
                    </div>

                    <asp:Button ID="btnUpdateDistrict" runat="server"
                        Text="Update District"
                        CssClass="btn btn-secondary btn-block"
                        ValidationGroup="UpdateDistrict"
                        OnClick="btnUpdateDistrict_Click" />

                    <asp:Button ID="btnDeleteDistrict" runat="server"
                       Text="Delete District"
                       CssClass="btn btn-danger btn-block mt-2"
                       CausesValidation="false"
                       OnClick="btnDeleteDistrict_Click"
                       OnClientClick="return confirm('Are you sure you want to delete this district?');" />

                </div>
            </div>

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