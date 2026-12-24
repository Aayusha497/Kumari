<asp:SqlDataSource runat="server"></asp:SqlDataSource>



<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="UserTicketHistory.aspx.cs" Inherits="Kumari.UserTicketHistory" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>User Ticket History - Cinema Management</title>
    <meta charset="utf-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1" />
    
    <!-- Bootstrap 5 CSS -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet" />
    <!-- Font Awesome for Icons -->
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css" />
    
    <style>
        body {
            background-color: #f8f9fa;
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
        }
        .navbar {
            box-shadow: 0 2px 4px rgba(0,0,0,.1);
        }
        .page-header {
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            color: white;
            padding: 40px 0;
            margin-bottom: 30px;
            border-radius: 0 0 20px 20px;
        }
        .report-card {
            background: white;
            border-radius: 10px;
            padding: 30px;
            box-shadow: 0 2px 8px rgba(0,0,0,.1);
            margin-bottom: 30px;
        }
        .filter-section {
            background: #f8f9fa;
            border-radius: 8px;
            padding: 20px;
            margin-bottom: 25px;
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
                            <a class="nav-link dropdown-toggle active" href="#" id="reportsDropdown" role="button" data-bs-toggle="dropdown">
                                <i class="fas fa-chart-bar"></i> Reports
                            </a>
                            <ul class="dropdown-menu">
                                <li><a class="dropdown-item active" href="UserTicketHistory.aspx">User Ticket History</a></li>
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
                <h1><i class="fas fa-history"></i> User Ticket History Report</h1>
                <p class="mb-0">View detailed ticket purchase history by user</p>
            </div>
        </div>

        <!-- Main Content -->
        <div class="container">
            <div class="report-card">
                <!-- Filter Dropdowns with Reset -->
                <div class="row mb-4">
                    <div class="col-md-4">
                        <label class="form-label">Select User</label>
                        <asp:DropDownList ID="ddlUserFilter" runat="server" CssClass="form-select" AutoPostBack="True" OnSelectedIndexChanged="ddlUserFilter_SelectedIndexChanged"
                            DataSourceID="SqlDataSourceUsers" DataTextField="userName" DataValueField="userId" AppendDataBoundItems="True">
                            <asp:ListItem Value="" Text="-- Select User --" Selected="True"></asp:ListItem>
                        </asp:DropDownList>
                    </div>
                    <div class="col-md-3">
                        <label class="form-label">Ticket Status</label>
                        <asp:DropDownList ID="ddlStatusFilter" runat="server" CssClass="form-select" AutoPostBack="True">
                            <asp:ListItem Value="" Text="-- All Statuses --" Selected="True"></asp:ListItem>
                            <asp:ListItem Value="Paid">Paid</asp:ListItem>
                            <asp:ListItem Value="Booked">Booked</asp:ListItem>
                            <asp:ListItem Value="Available">Available</asp:ListItem>
                        </asp:DropDownList>
                    </div>
                    <div class="col-md-3">
                        <label class="form-label">Movie</label>
                        <asp:DropDownList ID="ddlMovieFilter" runat="server" CssClass="form-select" AutoPostBack="True"
                            DataSourceID="SqlDataSourceMovies" DataTextField="movieTitle" DataValueField="movieId" AppendDataBoundItems="True">
                            <asp:ListItem Value="" Text="-- All Movies --" Selected="True"></asp:ListItem>
                        </asp:DropDownList>
                    </div>
                    <div class="col-md-2">
                        <label class="form-label">&nbsp;</label>
                        <asp:Button ID="btnReset" runat="server" Text="Reset Filters" CssClass="btn btn-secondary w-100" OnClick="btnReset_Click" />
                    </div>
                </div>

                <!-- User Details Panel (shown when user is selected) -->
                <asp:Panel ID="pnlUserDetails" runat="server" Visible="false" CssClass="alert alert-info mb-4">
                    <h5><i class="fas fa-user"></i> User Details</h5>
                    <div class="row">
                        <div class="col-md-3"><strong>Name:</strong> <asp:Label ID="lblUserName" runat="server"></asp:Label></div>
                        <div class="col-md-3"><strong>Email:</strong> <asp:Label ID="lblUserEmail" runat="server"></asp:Label></div>
                        <div class="col-md-3"><strong>Phone:</strong> <asp:Label ID="lblUserPhone" runat="server"></asp:Label></div>
                        <div class="col-md-3"><strong>Total Tickets:</strong> <asp:Label ID="lblTotalTickets" runat="server"></asp:Label></div>
                    </div>
                </asp:Panel>

                <!-- Report Title -->
                <h4 class="mb-4">
                    <i class="fas fa-ticket-alt text-primary"></i> Ticket History Records
                </h4>

                <!-- GridView -->
                <asp:GridView ID="GridViewTicketHistory" runat="server" 
                    AutoGenerateColumns="False" 
                    DataSourceID="SqlDataSourceTicketHistory"
                    CssClass="table table-striped table-hover"
                    GridLines="None"
                    AllowPaging="True"
                    PageSize="20"
                    AllowSorting="True">
                    <Columns>
                        <asp:BoundField DataField="userName" HeaderText="User Name" SortExpression="userName" />
                        <asp:BoundField DataField="userEmail" HeaderText="Email" SortExpression="userEmail" />
                        <asp:BoundField DataField="movieTitle" HeaderText="Movie" SortExpression="movieTitle" />
                        <asp:BoundField DataField="seatNumber" HeaderText="Seat" SortExpression="seatNumber" />
                        <asp:BoundField DataField="ticketType" HeaderText="Type" SortExpression="ticketType" />
                        <asp:BoundField DataField="ticketPrice" HeaderText="Price" SortExpression="ticketPrice" DataFormatString="Rs. {0:F2}" />
                        <asp:BoundField DataField="ticketStatus" HeaderText="Status" SortExpression="ticketStatus" />
                        <asp:BoundField DataField="purchaseDate" HeaderText="Purchase Date" SortExpression="purchaseDate" DataFormatString="{0:MM/dd/yyyy}" />
                    </Columns>
                    <PagerStyle CssClass="pagination-ys" HorizontalAlign="Center" />
                    <HeaderStyle CssClass="table-primary" />
                </asp:GridView>
            </div>
        </div>

        <!-- Data Sources -->
        <asp:SqlDataSource ID="SqlDataSourceUsers" runat="server" 
            ConnectionString="<%$ ConnectionStrings:ConnectionString %>" 
            ProviderName="<%$ ConnectionStrings:ConnectionString.ProviderName %>"
            SelectCommand="SELECT userId, userName FROM Users ORDER BY userName">
        </asp:SqlDataSource>

        <asp:SqlDataSource ID="SqlDataSourceMovies" runat="server" 
            ConnectionString="<%$ ConnectionStrings:ConnectionString %>" 
            ProviderName="<%$ ConnectionStrings:ConnectionString.ProviderName %>"
            SelectCommand="SELECT movieId, movieTitle FROM Movie ORDER BY movieTitle">
        </asp:SqlDataSource>

        <asp:SqlDataSource ID="SqlDataSourceTicketHistory" runat="server" 
            ConnectionString="<%$ ConnectionStrings:ConnectionString %>" 
            ProviderName="<%$ ConnectionStrings:ConnectionString.ProviderName %>"
            SelectCommand="SELECT U.userId, U.userName, U.userEmail, M.movieId, M.movieTitle, T.seatNumber, T.ticketType, T.ticketPrice, T.ticketStatus, TT.purchaseDate 
                           FROM Ticket T 
                           INNER JOIN Ticket_Table TT ON T.ticketId = TT.ticketId 
                           INNER JOIN Users U ON TT.userId = U.userId 
                           INNER JOIN Movie M ON TT.movieId = M.movieId 
                           WHERE T.ticketStatus IN ('Paid', 'Booked')
                           AND (TT.purchaseDate >= ADD_MONTHS(SYSDATE, -6) OR TT.purchaseDate IS NULL)
                           ORDER BY TT.purchaseDate DESC NULLS LAST"
            FilterExpression="(CONVERT(userId, 'System.String') = '{0}' OR '{0}' = '') AND (ticketStatus = '{1}' OR '{1}' = '') AND (CONVERT(movieId, 'System.String') = '{2}' OR '{2}' = '')">
            <FilterParameters>
                <asp:ControlParameter Name="userId" ControlID="ddlUserFilter" PropertyName="SelectedValue" ConvertEmptyStringToNull="false" />
                <asp:ControlParameter Name="ticketStatus" ControlID="ddlStatusFilter" PropertyName="SelectedValue" ConvertEmptyStringToNull="false" />
                <asp:ControlParameter Name="movieId" ControlID="ddlMovieFilter" PropertyName="SelectedValue" ConvertEmptyStringToNull="false" />
            </FilterParameters>
        </asp:SqlDataSource>

        <asp:SqlDataSource ID="SqlDataSourceUserDetails" runat="server" 
            ConnectionString="<%$ ConnectionStrings:ConnectionString %>" 
            ProviderName="<%$ ConnectionStrings:ConnectionString.ProviderName %>"
            SelectCommand="SELECT userName, userEmail, userPhone FROM Users WHERE userId = :userId">
            <SelectParameters>
                <asp:ControlParameter Name="userId" ControlID="ddlUserFilter" PropertyName="SelectedValue" Type="Int32" />
            </SelectParameters>
        </asp:SqlDataSource>

    </form>

    <!-- Bootstrap 5 JS Bundle -->
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
