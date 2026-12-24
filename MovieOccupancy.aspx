<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="MovieOccupancy.aspx.cs" Inherits="Kumari.MovieOccupancy" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Movie Occupancy Report - Cinema Management</title>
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
        .progress-custom {
            height: 25px;
            font-weight: 600;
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
                                <li><a class="dropdown-item" href="UserTicketHistory.aspx">User Ticket History</a></li>
                                <li><a class="dropdown-item" href="TheaterDetails.aspx">Theater Details</a></li>
                                <li><a class="dropdown-item active" href="MovieOccupancy.aspx">Occupancy Report</a></li>
                            </ul>
                        </li>
                    </ul>
                </div>
            </div>
        </nav>

        <!-- Page Header -->
        <div class="page-header">
            <div class="container">
                <h1><i class="fas fa-chart-pie"></i> Movie Occupancy Report</h1>
                <p class="mb-0">View seat occupancy and booking statistics for each movie</p>
            </div>
        </div>

        <!-- Main Content -->
        <div class="container">
            <div class="report-card">
                <!-- Filter Dropdowns -->
                <div class="row mb-4">
                    <div class="col-md-8">
                        <label class="form-label">Select Movie</label>
                        <asp:DropDownList ID="ddlMovieFilter" runat="server" CssClass="form-select" AutoPostBack="True"
                            DataSourceID="SqlDataSourceMovies" DataTextField="movieTitle" DataValueField="movieTitle" AppendDataBoundItems="True">
                            <asp:ListItem Value="" Text="-- Select Movie --" Selected="True"></asp:ListItem>
                        </asp:DropDownList>
                    </div>
                    <div class="col-md-4">
                        <label class="form-label">&nbsp;</label>
                        <asp:Button ID="btnReset" runat="server" Text="Reset Filter" CssClass="btn btn-secondary w-100" OnClick="btnReset_Click" />
                    </div>
                </div>

                <!-- Report Title -->
                <h4 class="mb-4"><i class="fas fa-trophy text-primary"></i> Top 3 Theaters by Paid Seat Occupancy </h4>

                <!-- GridView -->
                <asp:GridView ID="GridViewOccupancy" runat="server" 
                    AutoGenerateColumns="False" 
                    DataSourceID="SqlDataSourceOccupancy"
                    CssClass="table table-striped table-hover"
                    GridLines="None"
                    AllowPaging="False"
                    AllowSorting="True">
                    <Columns>
                        <asp:TemplateField HeaderText="Rank">
                            <ItemTemplate>
                                <%# Container.DataItemIndex + 1 %>
                            </ItemTemplate>
                        </asp:TemplateField>
                        <asp:BoundField DataField="movieTitle" HeaderText="Movie" SortExpression="movieTitle" />
                        <asp:BoundField DataField="cinemaName" HeaderText="Cinema" SortExpression="cinemaName" />
                        <asp:BoundField DataField="cinemaLocation" HeaderText="Location" SortExpression="cinemaLocation" />
                        <asp:BoundField DataField="hallName" HeaderText="Hall" SortExpression="hallName" />
                        <asp:BoundField DataField="hallCapacity" HeaderText="Total Capacity" SortExpression="hallCapacity" />
                        <asp:BoundField DataField="paidTickets" HeaderText="Paid Tickets" SortExpression="paidTickets" />
                        <asp:TemplateField HeaderText="Occupancy %" SortExpression="occupancyRate">
                            <ItemTemplate>
                                <div class="progress progress-custom">
                                    <div class="progress-bar <%# Convert.ToDecimal(Eval("occupancyRate")) >= 80 ? "bg-success" : 
                                        Convert.ToDecimal(Eval("occupancyRate")) >= 50 ? "bg-warning" : "bg-danger" %>" 
                                        role="progressbar" 
                                        style='<%# "width: " + Eval("occupancyRate") + "%" %>'>
                                        <%# String.Format("{0:N2}%", Eval("occupancyRate")) %>
                                    </div>
                                </div>
                            </ItemTemplate>
                        </asp:TemplateField>
                    </Columns>
                    <HeaderStyle CssClass="table-info" />
                </asp:GridView>
            </div>
        </div>

        <!-- Data Sources -->
        <asp:SqlDataSource ID="SqlDataSourceMovies" runat="server" 
            ConnectionString="<%$ ConnectionStrings:ConnectionString %>" 
            ProviderName="<%$ ConnectionStrings:ConnectionString.ProviderName %>"
            SelectCommand="SELECT DISTINCT movieTitle FROM Movie ORDER BY movieTitle">
        </asp:SqlDataSource>

        <asp:SqlDataSource ID="SqlDataSourceOccupancy" runat="server" 
            ConnectionString="<%$ ConnectionStrings:ConnectionString %>" 
            ProviderName="<%$ ConnectionStrings:ConnectionString.ProviderName %>"
            SelectCommand="SELECT * FROM (
                SELECT 
                    M.movieTitle,
                    C.cinemaName,
                    C.cinemaLocation,
                    H.hallName,
                    H.hallCapacity,
                    COUNT(CASE WHEN T.ticketStatus = 'Paid' THEN 1 END) as paidTickets,
                    ROUND((COUNT(CASE WHEN T.ticketStatus = 'Paid' THEN 1 END) / H.hallCapacity) * 100, 2) as occupancyRate
                FROM Show_Table ST
                INNER JOIN Movie M ON ST.movieId = M.movieId
                INNER JOIN Cinema C ON ST.cinemaId = C.cinemaId
                INNER JOIN Hall H ON ST.hallId = H.hallId
                LEFT JOIN Ticket_Table TT ON ST.showId = TT.showId
                LEFT JOIN Ticket T ON TT.ticketId = T.ticketId
                WHERE M.movieTitle = :movieTitle OR :movieTitle IS NULL
                GROUP BY M.movieTitle, C.cinemaName, C.cinemaLocation, H.hallName, H.hallCapacity
                HAVING COUNT(CASE WHEN T.ticketStatus = 'Paid' THEN 1 END) > 0
                ORDER BY occupancyRate DESC
            ) WHERE ROWNUM <= 3"
            FilterExpression="movieTitle = '{0}' OR '{0}' = ''">
            <SelectParameters>
                <asp:ControlParameter Name="movieTitle" ControlID="ddlMovieFilter" PropertyName="SelectedValue" ConvertEmptyStringToNull="true" />
            </SelectParameters>
            <FilterParameters>
                <asp:ControlParameter Name="movieTitle" ControlID="ddlMovieFilter" PropertyName="SelectedValue" ConvertEmptyStringToNull="false" />
            </FilterParameters>
        </asp:SqlDataSource>

    </form>

    <!-- Bootstrap 5 JS Bundle -->
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
