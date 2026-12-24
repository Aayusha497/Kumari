<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="TheaterDetails.aspx.cs" Inherits="Kumari.TheaterDetails" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Theater Details - Cinema Management</title>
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
        .stat-card {
            border-radius: 8px;
            padding: 20px;
            margin-bottom: 20px;
            text-align: center;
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
                                <li><a class="dropdown-item active" href="TheaterDetails.aspx">Theater Details</a></li>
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
                <h1><i class="fas fa-building"></i> Theater Details Report</h1>
                <p class="mb-0">View comprehensive cinema and hall information</p>
            </div>
        </div>

        <!-- Main Content -->
        <div class="container">
            <!-- Statistics Row -->
            <div class="row mb-4">
                <div class="col-md-4">
                    <div class="stat-card bg-primary text-white">
                        <h3><asp:Label ID="lblTotalCinemas" runat="server" Text="0"></asp:Label></h3>
                        <p class="mb-0"><i class="fas fa-building"></i> Total Cinemas</p>
                    </div>
                </div>
                <div class="col-md-4">
                    <div class="stat-card bg-success text-white">
                        <h3><asp:Label ID="lblTotalHalls" runat="server" Text="0"></asp:Label></h3>
                        <p class="mb-0"><i class="fas fa-door-open"></i> Total Halls</p>
                    </div>
                </div>
                <div class="col-md-4">
                    <div class="stat-card bg-warning text-white">
                        <h3><asp:Label ID="lblTotalCapacity" runat="server" Text="0"></asp:Label></h3>
                        <p class="mb-0"><i class="fas fa-users"></i> Total Capacity</p>
                    </div>
                </div>
            </div>

            <div class="report-card">
                <!-- Filter Dropdowns with Reset -->
                <div class="row mb-4">
                    <div class="col-md-5">
                        <label class="form-label">Select Cinema</label>
                        <asp:DropDownList ID="ddlCinemaFilter" runat="server" CssClass="form-select" AutoPostBack="True"
                            DataSourceID="SqlDataSourceCinemaNames" DataTextField="cinemaName" DataValueField="cinemaName" AppendDataBoundItems="True"
                            OnSelectedIndexChanged="ddlCinemaFilter_SelectedIndexChanged">
                            <asp:ListItem Value="" Text="-- Select Cinema --" Selected="True"></asp:ListItem>
                        </asp:DropDownList>
                    </div>
                    <div class="col-md-5">
                        <label class="form-label">Select Hall</label>
                        <asp:DropDownList ID="ddlHallFilter" runat="server" CssClass="form-select" AutoPostBack="True"
                            DataSourceID="SqlDataSourceHallNames" DataTextField="hallName" DataValueField="hallName" AppendDataBoundItems="True"
                            OnSelectedIndexChanged="ddlHallFilter_SelectedIndexChanged">
                            <asp:ListItem Value="" Text="-- Select Hall --" Selected="True"></asp:ListItem>
                        </asp:DropDownList>
                    </div>
                    <div class="col-md-2">
                        <label class="form-label">&nbsp;</label>
                        <asp:Button ID="btnReset" runat="server" Text="Reset Filters" CssClass="btn btn-secondary w-100" OnClick="btnReset_Click" />
                    </div>
                </div>

                <!-- Theater/Hall Movies & Showtimes -->
                <h4 class="mb-4"><i class="fas fa-film text-primary"></i> Movies & Shows by Theater/Hall</h4>
                <asp:GridView ID="GridViewMovieShowtime" runat="server" 
                    AutoGenerateColumns="False" 
                    DataSourceID="SqlDataSourceMovieShowtime"
                    CssClass="table table-striped table-hover"
                    GridLines="None"
                    AllowPaging="True"
                    PageSize="15"
                    AllowSorting="True">
                    <Columns>
                        <asp:BoundField DataField="cinemaName" HeaderText="Cinema" SortExpression="cinemaName" />
                        <asp:BoundField DataField="cinemaLocation" HeaderText="Location" SortExpression="cinemaLocation" />
                        <asp:BoundField DataField="hallName" HeaderText="Hall" SortExpression="hallName" />
                        <asp:BoundField DataField="hallType" HeaderText="Hall Type" SortExpression="hallType" />
                        <asp:BoundField DataField="movieTitle" HeaderText="Movie" SortExpression="movieTitle" />
                        <asp:BoundField DataField="movieGenre" HeaderText="Genre" SortExpression="movieGenre" />
                        <asp:BoundField DataField="showDate" HeaderText="Show Date" SortExpression="showDate" DataFormatString="{0:MM/dd/yyyy}" />
                        <asp:BoundField DataField="STARTTIME" HeaderText="Start Time" SortExpression="STARTTIME" DataFormatString="{0:hh:mm tt}" />
                        <asp:BoundField DataField="ENDTIME" HeaderText="End Time" SortExpression="ENDTIME" DataFormatString="{0:hh:mm tt}" />
                    </Columns>
                    <PagerStyle CssClass="pagination-ys" HorizontalAlign="Center" />
                    <HeaderStyle CssClass="table-info" />
                </asp:GridView>
            </div>
        </div>

        <!-- Data Sources -->
        <asp:SqlDataSource ID="SqlDataSourceCinemaNames" runat="server" 
            ConnectionString="<%$ ConnectionStrings:ConnectionString %>" 
            ProviderName="<%$ ConnectionStrings:ConnectionString.ProviderName %>"
            SelectCommand="SELECT DISTINCT cinemaName FROM Cinema ORDER BY cinemaName">
        </asp:SqlDataSource>

        <asp:SqlDataSource ID="SqlDataSourceHallNames" runat="server" 
            ConnectionString="<%$ ConnectionStrings:ConnectionString %>" 
            ProviderName="<%$ ConnectionStrings:ConnectionString.ProviderName %>"
            SelectCommand="SELECT DISTINCT hallName FROM Hall ORDER BY hallName">
        </asp:SqlDataSource>

        <asp:SqlDataSource ID="SqlDataSourceMovieShowtime" runat="server" 
            ConnectionString="<%$ ConnectionStrings:ConnectionString %>" 
            ProviderName="<%$ ConnectionStrings:ConnectionString.ProviderName %>"
            SelectCommand="SELECT C.cinemaName, C.cinemaLocation, H.hallName, H.hallType, M.movieTitle, M.movieGenre, S.STARTTIME, S.ENDTIME, S.showDate 
                           FROM Show_Table ST
                           INNER JOIN Cinema C ON ST.cinemaId = C.cinemaId
                           INNER JOIN Hall H ON ST.hallId = H.hallId
                           INNER JOIN Movie M ON ST.movieId = M.movieId
                           INNER JOIN Show S ON ST.showId = S.showId
                           ORDER BY S.showDate DESC, S.STARTTIME"
            FilterExpression="(cinemaName = '{0}' OR '{0}' = '') AND (hallName = '{1}' OR '{1}' = '')">
            <FilterParameters>
                <asp:ControlParameter Name="cinemaName" ControlID="ddlCinemaFilter" PropertyName="SelectedValue" ConvertEmptyStringToNull="false" />
                <asp:ControlParameter Name="hallName" ControlID="ddlHallFilter" PropertyName="SelectedValue" ConvertEmptyStringToNull="false" />
            </FilterParameters>
        </asp:SqlDataSource>

        <asp:SqlDataSource ID="SqlDataSourceStats" runat="server" 
            ConnectionString="<%$ ConnectionStrings:ConnectionString %>" 
            ProviderName="<%$ ConnectionStrings:ConnectionString.ProviderName %>"
            SelectCommand="SELECT 
                (SELECT COUNT(*) FROM Cinema) as totalCinemas,
                (SELECT COUNT(*) FROM Hall) as totalHalls,
                (SELECT NVL(SUM(hallCapacity), 0) FROM Hall) as totalCapacity
                FROM DUAL">
        </asp:SqlDataSource>

    </form>

    <!-- Bootstrap 5 JS Bundle -->
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
