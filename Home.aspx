<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Home.aspx.cs" Inherits="Kumari.Home" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Home - Cinema Management</title>
    <meta charset="utf-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1" />
    
    <!-- Bootstrap 5 CSS -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet" />
    <!-- Font Awesome for Icons -->
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css" />
    
    <style>
        body {
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            min-height: 100vh;
        }
        .navbar {
            box-shadow: 0 2px 4px rgba(0,0,0,.1);
        }
        .page-header {
            color: white;
            padding: 40px 0 20px 0;
            text-align: center;
        }
        .page-header h1 {
            font-size: 3rem;
            font-weight: 700;
            margin-bottom: 10px;
        }
        .search-box {
            max-width: 600px;
            margin: 20px auto;
        }
        .cards-container {
            padding: 40px 0;
        }
        .module-card {
            background: white;
            border-radius: 20px;
            padding: 0;
            margin-bottom: 30px;
            box-shadow: 0 10px 30px rgba(0,0,0,.2);
            transition: transform 0.3s, box-shadow 0.3s;
            overflow: hidden;
            cursor: pointer;
            text-decoration: none;
            display: block;
            height: 280px;
        }
        .module-card:hover {
            transform: translateY(-10px);
            box-shadow: 0 15px 40px rgba(0,0,0,.3);
        }
        .card-image {
            height: 180px;
            display: flex;
            align-items: center;
            justify-content: center;
            position: relative;
            overflow: hidden;
        }
        .card-icon {
            font-size: 80px;
            color: white;
            z-index: 2;
        }
        .card-content {
            padding: 20px;
            background: white;
        }
        .card-title {
            font-size: 1.5rem;
            font-weight: 700;
            color: #333;
            margin: 0 0 5px 0;
        }
        .card-subtitle {
            font-size: 0.9rem;
            color: #666;
            margin: 0;
        }
        .bg-card-users { background: linear-gradient(135deg, #667eea 0%, #764ba2 100%); }
        .bg-card-movies { background: linear-gradient(135deg, #f093fb 0%, #f5576c 100%); }
        .bg-card-cinema { background: linear-gradient(135deg, #4facfe 0%, #00f2fe 100%); }
        .bg-card-halls { background: linear-gradient(135deg, #43e97b 0%, #38f9d7 100%); }
        .bg-card-shows { background: linear-gradient(135deg, #fa709a 0%, #fee140 100%); }
        .bg-card-tickets { background: linear-gradient(135deg, #30cfd0 0%, #330867 100%); }
        .bg-card-assign { background: linear-gradient(135deg, #a8edea 0%, #fed6e3 100%); }
        
        .additional-section {
            margin-top: 40px;
            padding-top: 30px;
            border-top: 2px solid rgba(255,255,255,0.3);
        }
        .section-title {
            color: white;
            text-align: center;
            font-size: 1.5rem;
            font-weight: 600;
            margin-bottom: 30px;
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
                            <a class="nav-link active" href="Home.aspx">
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
                <h1><i class="fas fa-film"></i> Cinema Management</h1>
                <p style="font-size: 1.1rem; opacity: 0.9;">Manage your cinema operations efficiently</p>
                
                <!-- Search Box -->
                <!--<div class="search-box">
                    <div class="input-group">
                        <span class="input-group-text bg-white"><i class="fas fa-search"></i></span>
                        <input type="text" class="form-control" placeholder="Search modules..." />
                    </div>
                </div>-->
            </div>
        </div>

        <!-- Main Content -->
        <div class="container cards-container">
            
            <!-- Basic Forms Cards -->
            <div class="row">
                <!-- User Details -->
                <div class="col-md-4 col-sm-6">
                    <a href="Users.aspx" class="module-card">
                        <div class="card-image bg-card-users">
                            <i class="fas fa-users card-icon"></i>
                        </div>
                        <div class="card-content">
                            <h3 class="card-title">User Details</h3>
                            <p class="card-subtitle">Manage user information</p>
                        </div>
                    </a>
                </div>

                <!-- Movie Details -->
                <div class="col-md-4 col-sm-6">
                    <a href="Movie.aspx" class="module-card">
                        <div class="card-image bg-card-movies">
                            <i class="fas fa-film card-icon"></i>
                        </div>
                        <div class="card-content">
                            <h3 class="card-title">Movie Details</h3>
                            <p class="card-subtitle">Manage movie catalog</p>
                        </div>
                    </a>
                </div>

                <!-- Theater City Hall -->
                <div class="col-md-4 col-sm-6">
                    <a href="TheaterCityHall.aspx" class="module-card">
                        <div class="card-image bg-card-cinema">
                            <i class="fas fa-map-marked-alt card-icon"></i>
                        </div>
                        <div class="card-content">
                            <h3 class="card-title">Theater City Hall</h3>
                            <p class="card-subtitle">Complete theater & hall overview</p>
                        </div>
                    </a>
                </div>

                <!-- Show Details -->
                <div class="col-md-4 col-sm-6">
                    <a href="Show.aspx" class="module-card">
                        <div class="card-image bg-card-shows">
                            <i class="fas fa-clock card-icon"></i>
                        </div>
                        <div class="card-content">
                            <h3 class="card-title">Showtimes Details</h3>
                            <p class="card-subtitle">Complete movie schedules</p>
                        </div>
                    </a>
                </div>

                <!-- Ticket Details -->
                <div class="col-md-4 col-sm-6">
                    <a href="Ticket.aspx" class="module-card">
                        <div class="card-image bg-card-tickets">
                            <i class="fas fa-ticket-alt card-icon"></i>
                        </div>
                        <div class="card-content">
                            <h3 class="card-title">Ticket Details</h3>
                            <p class="card-subtitle">Manage ticket bookings</p>
                        </div>
                    </a>
                </div>
            </div>

            <!-- Additional Features Section -->
            <!-- <div class="additional-section">
                <h2 class="section-title"><i class="fas fa-star"></i> Additional Features</h2>
                <div class="row justify-content-center"> -->
                    <!-- Assign Movies -->
                    <!--<div class="col-md-4 col-sm-6">
                        <a href="MovieTable.aspx" class="module-card">
                            <div class="card-image bg-card-assign">
                                <i class="fas fa-link card-icon" style="color: #667eea;"></i>
                            </div>
                            <div class="card-content">
                                <h3 class="card-title">Assign Movies</h3>
                                <p class="card-subtitle">Link movies to users</p>
                            </div>
                        </a>
                    </div> 
                </div>
            </div> -->

        </div>

    </form>

    <!-- Bootstrap 5 JS Bundle -->
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
