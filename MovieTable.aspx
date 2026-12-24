<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="MovieTable.aspx.cs" Inherits="Kumari.MovieTable" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Assign Movie to User - Cinema Management</title>
    <meta charset="utf-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1" />

    <!-- Bootstrap 5 CSS -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet" />
    <!-- Font Awesome -->
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css" />

    <style>
        body {
            background-color: #f8f9fa;
        }
        .page-header {
            background: linear-gradient(135deg, #a8edea 0%, #fed6e3 100%);
            color: white;
            padding: 30px 0;
            margin-bottom: 30px;
        }
        .content-card {
            background: white;
            border-radius: 10px;
            padding: 25px;
            box-shadow: 0 2px 4px rgba(0,0,0,.1);
        }
    </style>
</head>
<body>
    <form id="form1" runat="server">
        <!-- Navigation Bar -->
        <nav class="navbar navbar-expand-lg navbar-dark bg-dark">
            <div class="container-fluid">
                <a class="navbar-brand" href="Home.aspx">
                    <i class="fas fa-film"></i> Cinema Management
                </a>
                <button class="navbar-toggler" type="button" data-bs-toggle="collapse" data-bs-target="#navbarNav">
                    <span class="navbar-toggler-icon"></span>
                </button>
                <div class="collapse navbar-collapse" id="navbarNav">
                    <ul class="navbar-nav ms-auto">
                        <li class="nav-item">
                            <a class="nav-link" href="Home.aspx">
                                <i class="fas fa-home"></i> Home
                            </a>
                        </li>
                        <li class="nav-item">
                            <a class="nav-link" href="Default.aspx">
                                <i class="fas fa-chart-line"></i> Dashboard
                            </a>
                        </li>
                        <li class="nav-item dropdown">
                            <a class="nav-link dropdown-toggle" href="#" id="reportsDropdown" role="button" data-bs-toggle="dropdown">
                                <i class="fas fa-chart-bar"></i> Reports
                            </a>
                            <ul class="dropdown-menu">
                                <li><a class="dropdown-item" href="UserTicketHistory.aspx">User Ticket History</a></li>
                                <li><a class="dropdown-item" href="TheaterDetails.aspx">Theater Details</a></li>
                                <li><a class="dropdown-item" href="MovieOccupancy.aspx">Occupancy Report</a></li>
                            </ul>
                        </li>
                    </ul>
                </div>
            </div>
        </nav>

        <!-- Page Header -->
        <div class="page-header">
            <div class="container">
                <h1><i class="fas fa-link"></i> Assign Movie to User</h1>
                <p class="mb-0">Link movies to specific users</p>
            </div>
        </div>

        <!-- Main Content -->
        <div class="container">
            <div class="content-card">
                <h4 class="mb-4">Create Assignment</h4>

                <!-- USER DROPDOWN -->
                <div class="mb-3">
                    <asp:Label ID="lblUser" runat="server" Text="Select User:" CssClass="form-label"></asp:Label>
                    <asp:DropDownList ID="ddlUser" runat="server" 
                        DataSourceID="SqlDataSourceUsers" 
                        DataTextField="userName" 
                        DataValueField="userId"
                        AppendDataBoundItems="True"
                        CssClass="form-select">
                        <asp:ListItem Value="" Text="-- Select User --"></asp:ListItem>
                    </asp:DropDownList>
                    <asp:RequiredFieldValidator
                        ID="rfvUser"
                        runat="server"
                        ControlToValidate="ddlUser"
                        ErrorMessage="Please select a user"
                        CssClass="text-danger"
                        InitialValue="">
                    </asp:RequiredFieldValidator>
                </div>

                <!-- MOVIE DROPDOWN -->
                <div class="mb-3">
                    <asp:Label ID="lblMovie" runat="server" Text="Select Movie:" CssClass="form-label"></asp:Label>
                    <asp:DropDownList ID="ddlMovie" runat="server" 
                        DataSourceID="SqlDataSourceMovies" 
                        DataTextField="movieTitle" 
                        DataValueField="movieId"
                        AppendDataBoundItems="True"
                        CssClass="form-select">
                        <asp:ListItem Value="" Text="-- Select Movie --"></asp:ListItem>
                    </asp:DropDownList>
                    <asp:RequiredFieldValidator
                        ID="rfvMovie"
                        runat="server"
                        ControlToValidate="ddlMovie"
                        ErrorMessage="Please select a movie"
                        CssClass="text-danger"
                        InitialValue="">
                    </asp:RequiredFieldValidator>
                </div>

                <!-- INSERT BUTTON -->
                <asp:Button ID="btnInsert" runat="server" Text="Assign Movie to User" OnClick="btnInsert_Click" CssClass="btn btn-primary" />
                <asp:Label ID="lblMessage" runat="server" CssClass="text-success ms-3"></asp:Label>
            </div>
        </div>

        <!-- Grid Section -->
        <div class="container mt-4 mb-5">
            <div class="content-card">
                <h4 class="mb-4"><i class="fas fa-list"></i> Movie-User Assignments</h4>

                <!-- GRIDVIEW -->
                <asp:GridView ID="GridViewMovieTable" runat="server" 
                    AutoGenerateColumns="False" 
                    DataKeyNames="movieTableId"
                    DataSourceID="SqlDataSourceMovieTable"
                    AllowPaging="True" 
                    AllowSorting="True"
                    PageSize="10"
                    CssClass="table table-striped table-hover"
                    GridLines="None"
                    OnRowDeleted="GridViewMovieTable_RowDeleted">
                    <Columns>
                        <asp:BoundField DataField="movieTableId" HeaderText="ID" ReadOnly="True" SortExpression="movieTableId" InsertVisible="False" />
                        <asp:BoundField DataField="userName" HeaderText="User Name" SortExpression="userName" ReadOnly="True" />
                        <asp:BoundField DataField="userEmail" HeaderText="Email" SortExpression="userEmail" ReadOnly="True" />
                        <asp:BoundField DataField="movieTitle" HeaderText="Movie Title" SortExpression="movieTitle" ReadOnly="True" />
                        <asp:BoundField DataField="movieDuration" HeaderText="Duration (min)" SortExpression="movieDuration" ReadOnly="True" />
                        <asp:BoundField DataField="releaseDate" HeaderText="Release Date" SortExpression="releaseDate" ReadOnly="True" DataFormatString="{0:MM/dd/yyyy}" />
                        <asp:CommandField ShowDeleteButton="True" ButtonType="Button" ControlStyle-CssClass="btn btn-danger btn-sm" />
                    </Columns>
                    <HeaderStyle CssClass="table-primary" />
                    <PagerStyle HorizontalAlign="Center" />
                </asp:GridView>
            </div>
        </div>

        <!-- SQL DATA SOURCES -->

        <!-- Users DataSource for DropDownList -->
        <asp:SqlDataSource ID="SqlDataSourceUsers" runat="server" 
            ConnectionString="<%$ ConnectionStrings:ConnectionString %>" 
            ProviderName="<%$ ConnectionStrings:ConnectionString.ProviderName %>"
            SelectCommand="SELECT userId, userName FROM Users ORDER BY userName">
        </asp:SqlDataSource>

        <!-- Movies DataSource for DropDownList -->
        <asp:SqlDataSource ID="SqlDataSourceMovies" runat="server" 
            ConnectionString="<%$ ConnectionStrings:ConnectionString %>" 
            ProviderName="<%$ ConnectionStrings:ConnectionString.ProviderName %>"
            SelectCommand="SELECT movieId, movieTitle FROM Movie ORDER BY movieTitle">
        </asp:SqlDataSource>

        <!-- Movie_Table DataSource for GridView with JOIN -->
        <asp:SqlDataSource ID="SqlDataSourceMovieTable" runat="server" 
            ConnectionString="<%$ ConnectionStrings:ConnectionString %>" 
            ProviderName="<%$ ConnectionStrings:ConnectionString.ProviderName %>"
            SelectCommand="SELECT MT.movieTableId, MT.userId, MT.movieId, U.userName, U.userEmail, M.movieTitle, M.movieDuration, M.releaseDate 
                           FROM Movie_Table MT 
                           INNER JOIN Users U ON MT.userId = U.userId 
                           INNER JOIN Movie M ON MT.movieId = M.movieId 
                           ORDER BY MT.movieTableId DESC"
            DeleteCommand="DELETE FROM Movie_Table WHERE movieTableId = :movieTableId">
            <DeleteParameters>
                <asp:Parameter Name="movieTableId" Type="Decimal" />
            </DeleteParameters>
        </asp:SqlDataSource>

    </form>

    <!-- Bootstrap 5 JS Bundle -->
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
