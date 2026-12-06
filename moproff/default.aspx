<%@ Page Title="" Language="C#" MasterPageFile="~/moprofmaster.master" AutoEventWireup="true" CodeBehind="default.aspx.cs" Inherits="moproff.homepage" %>

<asp:Content ID="Content1" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">

<style>

    .join-btn {
        transition: 0.3s;
        border-radius: 6px;
    }

    .join-btn:hover {
        transform: translateY(-4px);
        box-shadow: 0 10px 25px rgba(0, 0, 0, 0.18);
    }


    .subject-card {
        transition: 0.3s;
        border-top: 5px solid #2878EB;
    }

    .subject-card:hover {
        transform: translateY(-6px);
        box-shadow: 0 12px 28px rgba(0, 0, 0, 0.15) !important;
    }

    .subject-icon {
        width: 60px;
        height: 60px;
        border-radius: 50%;
        background-color: #2878EB;
        color: white;
        display: flex;
        align-items: center;
        justify-content: center;
        font-size: 26px;
        margin: 0 auto 18px auto;
    }

    .recommendation-card {
        transition: 0.3s;
        border-top: 5px solid #2878EB;
    }

    .recommendation-card:hover {
        transform: translateY(-6px);
        box-shadow: 0 12px 28px rgba(0, 0, 0, 0.15) !important;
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

    .feature-card {
        transition: 0.3s;
        border-top: 5px solid #2878EB;
        min-height: 240px;
    }

    .feature-card:hover {
        transform: translateY(-6px);
        box-shadow: 0 12px 28px rgba(0, 0, 0, 0.15) !important;
    }

    .feature-icon {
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

    .stat-box {
        transition: 0.3s;
    }

    .stat-box:hover {
        transform: translateY(-5px);
        box-shadow: 0 10px 25px rgba(0, 0, 0, 0.15);
    }

    .about-image {
        border-radius: 12px;
        box-shadow: 0 10px 25px rgba(0, 0, 0, 0.15);
        display: block;
    }

    .search-box-shadow {
        box-shadow: 0 10px 30px rgba(0, 0, 0, 0.25);
    }
</style>

<!-- Header Start -->
<div class="jumbotron jumbotron-fluid position-relative overlay-bottom" style="margin-bottom: 70px;">
    <div class="container text-center my-5 py-5">
        <h1 class="text-white mt-4 mb-4">Find Private Tutors in Mauritius</h1>
        <h1 class="text-white display-1 mb-5">MoProf</h1>

        <div class="mx-auto mb-5 search-box-shadow" style="width: 100%; max-width: 750px;">
            <div class="input-group">
                <asp:TextBox ID="txtSearchSubject" runat="server"
                    CssClass="form-control border-light"
                    Style="padding: 30px 25px;"
                    placeholder="Search subject, tutor, category, district or grade">
                </asp:TextBox>

                <div class="input-group-append">
                    <asp:Button ID="btnSearchSubject" runat="server"
                        Text="Search"
                        CssClass="btn btn-secondary px-4 px-lg-5"
                        OnClick="btnSearchSubject_Click"
                        ValidationGroup="SubjectSearch" />
                </div>
            </div>
        </div>

        <asp:RequiredFieldValidator ID="rfvSearchSubject" runat="server"
            ControlToValidate="txtSearchSubject"
            ErrorMessage="Please enter a search keyword"
            ForeColor="White"
            Display="Dynamic"
            ValidationGroup="SubjectSearch">
        </asp:RequiredFieldValidator>

        <br />

        <asp:Button ID="btnShowAllSubjects" runat="server"
            Text="Show All Subjects"
            CssClass="btn btn-outline-light mt-3 px-4 py-2"
            CausesValidation="false"
            OnClick="btnShowAllSubjects_Click" />
    </div>
</div>
<!-- Header End -->

<!-- Subject List Start -->
<div class="container-fluid py-5" id="subjects">
    <div class="container py-5">

        <div class="section-title text-center position-relative mb-5">
            <h6 class="d-inline-block position-relative text-secondary text-uppercase pb-2">Subjects</h6>
            <h1 class="display-4">Available Subjects</h1>
            <p class="text-muted">Browse subjects offered by private tutors across Mauritius.</p>
            <asp:Label ID="lblSubjectMessage" runat="server" CssClass="d-block mt-3 font-weight-bold"></asp:Label>
        </div>

        <div class="row">
            <asp:Repeater ID="rptSubjects" runat="server">
                <ItemTemplate>
                    <div class="col-lg-4 col-md-6 mb-4">
                        <div class="subject-card bg-white rounded shadow-sm h-100 p-4">

                            <div class="subject-icon">
                                <i class="fa fa-book"></i>
                            </div>

                            <div class="text-center mb-3">
                                <span class="badge badge-primary px-2 py-2">
                                    <%# Eval("Category_Name") %>
                                </span>

                                <span class="badge badge-secondary px-2 py-2">
                                    <%# Eval("Grade_Name") %>
                                </span>

                                <span class="badge badge-success px-2 py-2">
                                    <%# Eval("Availability") %>
                                </span>
                            </div>

                            <h4 class="text-primary text-center mb-3">
                                <%# Eval("Subject_Name") %>
                            </h4>

                            <p class="mb-2">
                                <i class="fa fa-user text-secondary mr-2"></i>
                                <strong>Tutor:</strong> <%# Eval("Full_Name") %>
                            </p>

                            <p class="mb-2">
                                <i class="fa fa-map-marker-alt text-secondary mr-2"></i>
                                <strong>District:</strong> <%# Eval("District_Name") %>
                            </p>

                            <p class="mb-2">
                                <i class="fa fa-calendar text-secondary mr-2"></i>
                                <strong>Schedule:</strong> <%# Eval("Schedule") %>
                            </p>

                            <p class="mb-3">
                                <i class="fa fa-money-bill text-secondary mr-2"></i>
                                <strong>Fees:</strong> Rs <%# Eval("Fees") %>
                            </p>

                            <a href='ReserveSeat.aspx?id=<%# Eval("Subject_Id") %>' class="btn btn-primary btn-block mt-4">
                                Reserve Seat
                            </a>

                        </div>
                    </div>
                </ItemTemplate>
            </asp:Repeater>
        </div>

    </div>
</div>
<!-- Subject List End -->

<!-- Recommendations Start -->
<div class="container-fluid py-5 bg-light">
    <div class="container py-5">

        <div class="section-title text-center position-relative mb-5">
            <h6 class="d-inline-block position-relative text-secondary text-uppercase pb-2">Recommendations</h6>
            <h1 class="display-4">Student Testimonials</h1>
            <p class="text-muted">See what students say about tutors on MoProf.</p>
            <asp:Label ID="lblRecommendationMessage" runat="server" CssClass="d-block mt-3 font-weight-bold"></asp:Label>
        </div>

        <div class="row">
            <asp:Repeater ID="rptRecommendations" runat="server">
                <ItemTemplate>
                    <div class="col-lg-4 col-md-6 mb-4">
                        <div class="recommendation-card bg-white rounded shadow-sm h-100 p-4">

                            <div class="recommendation-icon">
                                <i class="fa fa-star"></i>
                            </div>

                            <div class="text-center mb-3">
                                <span class="badge badge-warning px-3 py-2">
                                    Rating: <%# Eval("Rating") %>/5
                                </span>
                            </div>

                            <p class="text-muted text-center mb-4" style="line-height: 1.7;">
                                “<%# Eval("Testimonial") %>”
                            </p>

                            <hr />

                            <p class="mb-2">
                                <i class="fa fa-user-graduate text-secondary mr-2"></i>
                                <strong>Student:</strong> <%# Eval("StudentName") %>
                            </p>

                            <p class="mb-2">
                                <i class="fa fa-chalkboard-teacher text-secondary mr-2"></i>
                                <strong>Tutor:</strong> <%# Eval("TutorName") %>
                            </p>

                            <p class="mb-0">
                                <i class="fa fa-calendar text-secondary mr-2"></i>
                                <strong>Date:</strong> <%# Eval("Recommendation_Date", "{0:dd/MM/yyyy}") %>
                            </p>

                        </div>
                    </div>
                </ItemTemplate>
            </asp:Repeater>
        </div>

    </div>
</div>
<!-- Recommendations End -->

<!-- About Start -->
<div class="container-fluid py-5">
    <div class="container py-5">
        <div class="row align-items-center">

            <div class="col-lg-5 mb-5 mb-lg-0">
    <div class="position-relative" style="height: 420px;">
        <img class="w-100 h-100 about-image"
             src="<%= ResolveUrl("~/img/about.jpg") %>"
             style="object-fit: cover;"
             alt="About MoProf" />
    </div>
</div>
       

            <div class="col-lg-7">
                <div class="section-title position-relative mb-4">
                    <h6 class="d-inline-block position-relative text-secondary text-uppercase pb-2">About MoProf</h6>
                    <h1 class="display-4">Connecting Students with Private Tutors</h1>
                </div>

                <p class="text-muted" style="line-height: 1.8;">
                    MoProf is an online platform that helps students find private tutors based on subject,
                    category, district, availability, fees, schedule and teaching experience. Students can
                    register, upload academic results, reserve seats and recommend tutors.
                </p>

                <div class="row pt-3 mx-0">
                    <div class="col-md-4 px-1 mb-3">
                        <div class="stat-box bg-success text-center p-4 rounded">
                            <h1 class="text-white">50+</h1>
                            <h6 class="text-uppercase text-white">Subjects</h6>
                        </div>
                    </div>

                    <div class="col-md-4 px-1 mb-3">
                        <div class="stat-box bg-primary text-center p-4 rounded">
                            <h1 class="text-white">100+</h1>
                            <h6 class="text-uppercase text-white">Tutors</h6>
                        </div>
                    </div>

                    <div class="col-md-4 px-1 mb-3">
                        <div class="stat-box bg-warning text-center p-4 rounded">
                            <h1 class="text-white">500+</h1>
                            <h6 class="text-uppercase text-white">Students</h6>
                        </div>
                    </div>
                </div>

               <a href="StudentRegister.aspx" class="btn btn-primary px-4 py-3 mt-3 join-btn">
    <i class="fa fa-user-graduate mr-2"></i>
    Join as Student
</a>

<a href="TutorRegister.aspx" class="btn btn-secondary px-4 py-3 mt-3 ml-2 join-btn">
    <i class="fa fa-chalkboard-teacher mr-2"></i>
    Join as Tutor
</a>


            </div>
        </div>
    </div>
</div>
<!-- About End -->

<!-- Features Start -->
<div class="container-fluid bg-image" style="margin: 90px 0;">
    <div class="container py-5">

        <div class="section-title text-center position-relative mb-5">
            <h6 class="d-inline-block position-relative text-secondary text-uppercase pb-2">Features</h6>
            <h1 class="display-4">Why Use MoProf?</h1>
            <p class="text-muted">MoProf provides a simple way for students and tutors to connect.</p>
        </div>

        <div class="row">

            <div class="col-lg-4 col-md-6 mb-4">
                <div class="feature-card bg-white rounded shadow-sm p-4 text-center h-100">
                    <div class="feature-icon">
                        <i class="fa fa-search"></i>
                    </div>
                    <h4 class="text-primary mb-3">Search Tutors</h4>
                    <p class="text-muted">Students can search tutors by subject, category, district, grade and tutor name.</p>
                </div>
            </div>

            <div class="col-lg-4 col-md-6 mb-4">
                <div class="feature-card bg-white rounded shadow-sm p-4 text-center h-100">
                    <div class="feature-icon">
                        <i class="fa fa-calendar-check"></i>
                    </div>
                    <h4 class="text-primary mb-3">Reserve Seats</h4>
                    <p class="text-muted">Students can reserve seats and tutors can accept or reject booking requests.</p>
                </div>
            </div>

            <div class="col-lg-4 col-md-6 mb-4">
                <div class="feature-card bg-white rounded shadow-sm p-4 text-center h-100">
                    <div class="feature-icon">
                        <i class="fa fa-star"></i>
                    </div>
                    <h4 class="text-primary mb-3">Recommendations</h4>
                    <p class="text-muted">Students can rate tutors and testimonials are displayed on the homepage.</p>
                </div>
            </div>

        </div>
    </div>
</div>
<!-- Features End -->

</asp:Content>