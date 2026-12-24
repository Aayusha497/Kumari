<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Default.aspx.cs" Inherits="Kumari.Default" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Cinema Management Dashboard</title>
    <meta charset="utf-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1" />

    <!-- Bootstrap 5 CSS -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet" />
    <!-- Font Awesome for Icons -->
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css" />
    <!-- Chart.js -->
    <script src="https://cdn.jsdelivr.net/npm/chart.js"></script>

    <style>
        body {
            background-color: #f8f9fa;
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
        }

        .navbar {
            box-shadow: 0 2px 4px rgba(0,0,0,.1);
        }

        /* FIXED CARD SIZE */
        .stat-card {
            border-radius: 10px;
            padding: 20px;
            margin-bottom: 20px;
            box-shadow: 0 4px 6px rgba(0,0,0,.1);
            transition: transform 0.3s;

            height: 140px;          /* FIX */
            display: flex;          /* FIX */
            align-items: center;    /* FIX */
        }

        .stat-card:hover {
            transform: translateY(-5px);
        }

        .stat-icon {
            font-size: 3rem;
            opacity: 0.8;
        }

        /* ADJUSTMENT FOR BALANCE */
        .stat-number {
            font-size: 2rem;
            font-weight: bold;
        }

        .stat-label {
            font-size: 1rem;
            text-transform: uppercase;
            opacity: 0.9;
        }

        .chart-container {
            background: white;
            border-radius: 10px;
            padding: 20px;
            margin-bottom: 20px;
            box-shadow: 0 2px 4px rgba(0,0,0,.1);
        }

        .chart-title {
            font-size: 1.3rem;
            font-weight: 600;
            margin-bottom: 20px;
            color: #333;
        }

        .dashboard-header {
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            color: white;
            padding: 40px 0;
            margin-bottom: 30px;
            border-radius: 0 0 20px 20px;
        }

        .welcome-text {
            font-size: 2.5rem;
            font-weight: 700;
        }

        .subtitle-text {
            font-size: 1.1rem;
            opacity: 0.9;
        }

        .canvas-wrap {
            position: relative;
            height: 340px;
            width: 100%;
        }

        .table {
            margin-bottom: 0;
        }
    </style>
</head>
<body>
    <form id="form1" runat="server">
        <!-- Hidden fields for chart data -->
        <asp:HiddenField ID="hfTicketsMovieLabels" runat="server" />
        <asp:HiddenField ID="hfTicketsMovieValues" runat="server" />

        <asp:HiddenField ID="hfGenreLabels" runat="server" />
        <asp:HiddenField ID="hfGenreValues" runat="server" />

        <asp:HiddenField ID="hfRevenueMovieLabels" runat="server" />
        <asp:HiddenField ID="hfRevenueMovieValues" runat="server" />

        <asp:HiddenField ID="hfShowsCinemaLabels" runat="server" />
        <asp:HiddenField ID="hfShowsCinemaValues" runat="server" />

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
                            <a class="nav-link active" href="Default.aspx">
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

        <!-- Dashboard Header -->
        <div class="dashboard-header">
            <div class="container">
                <h1 class="welcome-text"><i class="fas fa-chart-line"></i> Dashboard Overview</h1>
                <p class="subtitle-text">Real-time cinema management statistics and insights</p>
            </div>
        </div>

        <!-- Main Content -->
        <div class="container">

            <!-- Statistics Cards Row -->
            <div class="row">
                <!-- Total Users Card -->
                <div class="col-md-3 col-sm-6">
                    <div class="stat-card bg-primary text-white">
                        <div class="d-flex justify-content-between align-items-center">
                            <div>
                                <div class="stat-label">Total Users</div>
                                <div class="stat-number">
                                    <asp:Label ID="lblTotalUsers" runat="server" Text="0"></asp:Label>
                                </div>
                            </div>
                            <div class="stat-icon">
                                <i class="fas fa-users"></i>
                            </div>
                        </div>
                    </div>
                </div>

                <!-- Total Movies Card -->
                <div class="col-md-3 col-sm-6">
                    <div class="stat-card bg-success text-white">
                        <div class="d-flex justify-content-between align-items-center">
                            <div>
                                <div class="stat-label">Total Movies</div>
                                <div class="stat-number">
                                    <asp:Label ID="lblTotalMovies" runat="server" Text="0"></asp:Label>
                                </div>
                            </div>
                            <div class="stat-icon">
                                <i class="fas fa-film"></i>
                            </div>
                        </div>
                    </div>
                </div>

                <!-- Total Revenue Card -->
                <div class="col-md-3">
                <div class="stat-card bg-warning text-white">
                    <div class="d-flex justify-content-between w-100">
                        <div>
                            <div class="stat-label">Total Revenue</div>
                            <div class="stat-number">
                                Rs. <asp:Label ID="lblTotalRevenue" runat="server" Text="0"></asp:Label>
                            </div>
                        </div>
                        <div class="stat-icon">
                            <i class="fas fa-rupee-sign"></i>
                        </div>
                    </div>
                </div>
            </div>

                <!-- Total Halls Card -->
                <div class="col-md-3 col-sm-6">
                    <div class="stat-card bg-danger text-white">
                        <div class="d-flex justify-content-between align-items-center">
                            <div>
                                <div class="stat-label">Total Halls</div>
                                <div class="stat-number">
                                    <asp:Label ID="lblTotalHalls" runat="server" Text="0"></asp:Label>
                                </div>
                            </div>
                            <div class="stat-icon">
                                <i class="fas fa-door-open"></i>
                            </div>
                        </div>
                    </div>
                </div>
            </div>

            <!-- Data Tables Row -->
            <div class="row">
                <!-- GridView: Top 5 Movies by Tickets Sold -->
                <div class="col-md-6">
                    <div class="chart-container">
                        <h3 class="chart-title">
                            <i class="fas fa-table text-primary"></i> Top 5 Movies by Tickets Sold
                        </h3>
                        <asp:GridView ID="GridViewTopMovies" runat="server"
                            AutoGenerateColumns="False"
                            DataSourceID="SqlDataSourceTopMovies"
                            CssClass="table table-striped table-hover"
                            GridLines="None"
                            BorderStyle="None">
                            <Columns>
                                <asp:BoundField DataField="movieTitle" HeaderText="Movie Title" />
                                <asp:BoundField DataField="ticketCount" HeaderText="Tickets Sold" />
                            </Columns>
                        </asp:GridView>
                    </div>
                </div>

                <!-- GridView: Movies by Genre Distribution -->
                <div class="col-md-6">
                    <div class="chart-container">
                        <h3 class="chart-title">
                            <i class="fas fa-table text-success"></i> Movies by Genre Distribution
                        </h3>
                        <asp:GridView ID="GridViewGenres" runat="server"
                            AutoGenerateColumns="False"
                            DataSourceID="SqlDataSourceGenres"
                            CssClass="table table-striped table-hover"
                            GridLines="None"
                            BorderStyle="None">
                            <Columns>
                                <asp:BoundField DataField="movieGenre" HeaderText="Genre" />
                                <asp:BoundField DataField="genreCount" HeaderText="Movie Count" />
                            </Columns>
                        </asp:GridView>
                    </div>
                </div>
            </div>

            <!-- Charts Row 1 -->
            <div class="row">
                <div class="col-md-6">
                    <div class="chart-container">
                        <h3 class="chart-title">
                            <i class="fas fa-chart-bar text-primary"></i> Tickets Sold by Movie
                        </h3>
                        <div class="canvas-wrap">
                            <canvas id="ticketsByMovieChart"></canvas>
                        </div>
                    </div>
                </div>

                <div class="col-md-6">
                    <div class="chart-container">
                        <h3 class="chart-title">
                            <i class="fas fa-chart-pie text-success"></i> Movies by Genre
                        </h3>
                        <div class="canvas-wrap">
                            <canvas id="genreChart"></canvas>
                        </div>
                    </div>
                </div>
            </div>

            <!-- Charts Row 2 -->
            <div class="row">
                <div class="col-md-6">
                    <div class="chart-container">
                        <h3 class="chart-title">
                            <i class="fas fa-money-bill-wave text-warning"></i> Revenue by Movie
                        </h3>
                        <div class="canvas-wrap">
                            <canvas id="revenueByMovieChart"></canvas>
                        </div>
                    </div>
                </div>

                <div class="col-md-6">
                    <div class="chart-container">
                        <h3 class="chart-title">
                            <i class="fas fa-building text-danger"></i> Shows by Cinema
                        </h3>
                        <div class="canvas-wrap">
                            <canvas id="showsByCinemaChart"></canvas>
                        </div>
                    </div>
                </div>
            </div>

        </div>

        <!-- SQL Data Sources -->

        <!-- Top 5 Movies by Tickets Sold -->
        <asp:SqlDataSource ID="SqlDataSourceTopMovies" runat="server"
            ConnectionString="<%$ ConnectionStrings:ConnectionString %>"
            ProviderName="<%$ ConnectionStrings:ConnectionString.ProviderName %>"
            SelectCommand="
                SELECT * FROM (
                    SELECT M.movieTitle, COUNT(TT.ticketId) AS ticketCount
                    FROM Ticket_Table TT
                    INNER JOIN Movie M ON TT.movieId = M.movieId
                    GROUP BY M.movieTitle
                    ORDER BY ticketCount DESC
                ) WHERE ROWNUM <= 5">
        </asp:SqlDataSource>

        <!-- Movies by Genre Distribution -->
        <asp:SqlDataSource ID="SqlDataSourceGenres" runat="server"
            ConnectionString="<%$ ConnectionStrings:ConnectionString %>"
            ProviderName="<%$ ConnectionStrings:ConnectionString.ProviderName %>"
            SelectCommand="SELECT movieGenre, COUNT(movieId) AS genreCount FROM Movie GROUP BY movieGenre ORDER BY genreCount DESC">
        </asp:SqlDataSource>

        <!-- Revenue by Movie -->
        <asp:SqlDataSource ID="SqlDataSourceRevenueByMovie" runat="server"
            ConnectionString="<%$ ConnectionStrings:ConnectionString %>"
            ProviderName="<%$ ConnectionStrings:ConnectionString.ProviderName %>"
            SelectCommand="
                SELECT * FROM (
                    SELECT M.movieTitle, NVL(SUM(T.ticketPrice), 0) AS totalRevenue
                    FROM Ticket_Table TT
                    INNER JOIN Ticket T ON TT.ticketId = T.ticketId
                    INNER JOIN Movie M ON TT.movieId = M.movieId
                    WHERE T.ticketStatus IN ('Paid', 'Booked')
                    GROUP BY M.movieTitle
                    ORDER BY totalRevenue DESC
                ) WHERE ROWNUM <= 5">
        </asp:SqlDataSource>

        <!-- Shows by Cinema -->
        <asp:SqlDataSource ID="SqlDataSourceShowsByCinema" runat="server"
            ConnectionString="<%$ ConnectionStrings:ConnectionString %>"
            ProviderName="<%$ ConnectionStrings:ConnectionString.ProviderName %>"
            SelectCommand="
                SELECT C.cinemaName, COUNT(SMCH.showId) AS showCount
                FROM SHOW_MOVIE_CINEMA_HALL SMCH
                INNER JOIN Cinema C ON SMCH.cinemaId = C.cinemaId
                GROUP BY C.cinemaName
                ORDER BY showCount DESC">
        </asp:SqlDataSource>

        <!-- Statistics Data Sources -->

        <!-- Total Users Count -->
        <asp:SqlDataSource ID="SqlDataSourceTotalUsers" runat="server"
            ConnectionString="<%$ ConnectionStrings:ConnectionString %>"
            ProviderName="<%$ ConnectionStrings:ConnectionString.ProviderName %>"
            SelectCommand="SELECT COUNT(*) AS totalUsers FROM Users">
        </asp:SqlDataSource>

        <!-- Total Movies Count -->
        <asp:SqlDataSource ID="SqlDataSourceTotalMovies" runat="server"
            ConnectionString="<%$ ConnectionStrings:ConnectionString %>"
            ProviderName="<%$ ConnectionStrings:ConnectionString.ProviderName %>"
            SelectCommand="SELECT COUNT(*) AS totalMovies FROM Movie">
        </asp:SqlDataSource>

        <!-- Total Revenue -->
        <asp:SqlDataSource ID="SqlDataSourceTotalRevenue" runat="server"
            ConnectionString="<%$ ConnectionStrings:ConnectionString %>"
            ProviderName="<%$ ConnectionStrings:ConnectionString.ProviderName %>"
            SelectCommand="SELECT NVL(SUM(ticketPrice), 0) AS totalRevenue FROM Ticket WHERE ticketStatus IN ('Paid', 'Booked')">
        </asp:SqlDataSource>

        <!-- Total Halls Count -->
        <asp:SqlDataSource ID="SqlDataSourceTotalHalls" runat="server"
            ConnectionString="<%$ ConnectionStrings:ConnectionString %>"
            ProviderName="<%$ ConnectionStrings:ConnectionString.ProviderName %>"
            SelectCommand="SELECT COUNT(*) AS totalHalls FROM Hall">
        </asp:SqlDataSource>

    </form>

    <!-- Bootstrap 5 JS Bundle -->
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>

    <script>
        function parseJsonField(id) {
            var el = document.getElementById(id);
            if (!el || !el.value) return [];
            try {
                return JSON.parse(el.value);
            } catch (e) {
                return [];
            }
        }

        function createDashboardCharts() {
            const ticketsLabels = parseJsonField('<%= hfTicketsMovieLabels.ClientID %>');
            const ticketsValues = parseJsonField('<%= hfTicketsMovieValues.ClientID %>');

            const genreLabels = parseJsonField('<%= hfGenreLabels.ClientID %>');
            const genreValues = parseJsonField('<%= hfGenreValues.ClientID %>');

            const revenueLabels = parseJsonField('<%= hfRevenueMovieLabels.ClientID %>');
            const revenueValues = parseJsonField('<%= hfRevenueMovieValues.ClientID %>');

            const cinemaLabels = parseJsonField('<%= hfShowsCinemaLabels.ClientID %>');
            const cinemaValues = parseJsonField('<%= hfShowsCinemaValues.ClientID %>');

            const chartOptions = {
                responsive: true,
                maintainAspectRatio: false
            };

            new Chart(document.getElementById('ticketsByMovieChart'), {
                type: 'bar',
                data: {
                    labels: ticketsLabels,
                    datasets: [{
                        label: 'Tickets Sold',
                        data: ticketsValues,
                        backgroundColor: [
                            '#0d6efd',
                            '#198754',
                            '#ffc107',
                            '#dc3545',
                            '#6f42c1'
                        ],
                        borderRadius: 6
                    }]
                },
                options: {
                    ...chartOptions,
                    plugins: {
                        legend: { display: false }
                    },
                    scales: {
                        y: {
                            beginAtZero: true,
                            ticks: { precision: 0 }
                        }
                    }
                }
            });

            new Chart(document.getElementById('genreChart'), {
                type: 'pie',
                data: {
                    labels: genreLabels,
                    datasets: [{
                        data: genreValues,
                        backgroundColor: [
                            '#198754',
                            '#0d6efd',
                            '#ffc107',
                            '#dc3545',
                            '#6f42c1',
                            '#20c997',
                            '#fd7e14',
                            '#6610f2'
                        ]
                    }]
                },
                options: chartOptions
            });

            new Chart(document.getElementById('revenueByMovieChart'), {
                type: 'doughnut',
                data: {
                    labels: revenueLabels,
                    datasets: [{
                        label: 'Revenue',
                        data: revenueValues,
                        backgroundColor: [
                            '#ffc107',
                            '#fd7e14',
                            '#20c997',
                            '#0d6efd',
                            '#dc3545'
                        ]
                    }]
                },
                options: chartOptions
            });

            new Chart(document.getElementById('showsByCinemaChart'), {
                type: 'bar',
                data: {
                    labels: cinemaLabels,
                    datasets: [{
                        label: 'Shows',
                        data: cinemaValues,
                        backgroundColor: [
                            '#dc3545',
                            '#0dcaf0',
                            '#198754',
                            '#6f42c1',
                            '#ffc107',
                            '#fd7e14'
                        ],
                        borderRadius: 6
                    }]
                },
                options: {
                    ...chartOptions,
                    plugins: {
                        legend: { display: false }
                    },
                    scales: {
                        y: {
                            beginAtZero: true,
                            ticks: { precision: 0 }
                        }
                    }
                }
            });
        }

        document.addEventListener('DOMContentLoaded', function () {
            createDashboardCharts();
        });
    </script>
</body>
</html>