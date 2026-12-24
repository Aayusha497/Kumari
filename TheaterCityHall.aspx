<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="TheaterCityHall.aspx.cs" Inherits="Kumari.TheaterCityHall" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Theater City Hall Management - Cinema System</title>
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
            background: linear-gradient(135deg, #4facfe 0%, #00f2fe 100%);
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
        /* Bootstrap Pagination Styling for GridView */
        .pagination-ys { padding-left: 0; margin: 20px 0; border-radius: 4px; }
        .pagination-ys table > tbody > tr > td { display: inline; }
        .pagination-ys table > tbody > tr > td > a,
        .pagination-ys table > tbody > tr > td > span { position: relative; float: left; padding: 8px 12px; line-height: 1.42857143; text-decoration: none; color: #007bff; background-color: #ffffff; border: 1px solid #dddddd; margin-left: -1px; }
        .pagination-ys table > tbody > tr > td > span { position: relative; float: left; padding: 8px 12px; line-height: 1.42857143; text-decoration: none; color: #fff; background-color: #007bff; border: 1px solid #007bff; }

        /* POPUP STYLES */
        .popup-overlay {
            display: none;
            position: fixed;
            top: 0; left: 0;
            width: 100%; height: 100%;
            background: rgba(0,0,0,0.6);
            z-index: 9999;
            justify-content: center;
            align-items: center;
        }
        .popup-overlay.show { display: flex; }
        .popup-box {
            background: white;
            border-radius: 15px;
            padding: 40px 30px;
            text-align: center;
            max-width: 450px;
            width: 90%;
            box-shadow: 0 15px 40px rgba(0,0,0,0.4);
            animation: popIn 0.3s ease;
        }
        @keyframes popIn {
            from { transform: scale(0.7); opacity: 0; }
            to   { transform: scale(1);   opacity: 1; }
        }
        .popup-icon {
            font-size: 70px;
            margin-bottom: 20px;
        }
        .popup-icon.success { color: #28a745; }
        .popup-icon.error { color: #dc3545; }
        .popup-icon.warning { color: #ffc107; }
        .popup-title {
            font-size: 24px;
            font-weight: 700;
            margin-bottom: 10px;
            color: #333;
        }
        .popup-message {
            font-size: 16px;
            color: #666;
            margin-bottom: 30px;
            line-height: 1.5;
        }
        .popup-btn {
            padding: 12px 35px;
            border: none;
            border-radius: 8px;
            font-size: 16px;
            font-weight: 600;
            cursor: pointer;
            transition: 0.3s;
            margin: 0 8px;
        }
        .popup-btn.btn-success {
            background: #28a745;
            color: white;
        }
        .popup-btn.btn-success:hover {
            background: #218838;
            transform: translateY(-2px);
            box-shadow: 0 4px 12px rgba(40,167,69,0.4);
        }
        .popup-btn.btn-error {
            background: #dc3545;
            color: white;
        }
        .popup-btn.btn-error:hover {
            background: #c82333;
            transform: translateY(-2px);
            box-shadow: 0 4px 12px rgba(220,53,69,0.4);
        }
        .popup-btn.confirm-yes {
            background: #dc3545;
            color: white;
        }
        .popup-btn.confirm-yes:hover {
            background: #c82333;
            transform: translateY(-2px);
            box-shadow: 0 4px 12px rgba(220,53,69,0.4);
        }
        .popup-btn.cancel {
            background: #6c757d;
            color: white;
        }
        .popup-btn.cancel:hover {
            background: #545b62;
            transform: translateY(-2px);
            box-shadow: 0 4px 12px rgba(108,117,125,0.4);
        }
    </style>
</head>
<body>
    <form id="form1" runat="server">
        <asp:ScriptManager ID="ScriptManager1" runat="server"></asp:ScriptManager>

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
                <h1><i class="fas fa-map-marked-alt"></i> Theater, City & Hall Details</h1>
                <p class="mb-0">Complete overview of all cinemas and their halls</p>
            </div>
        </div>

        <!-- UPDATE PANEL: This prevents the page from refreshing when clicking Edit/Delete -->
        <asp:UpdatePanel ID="UpdatePanel1" runat="server">
            <ContentTemplate>
                
                <!-- Main Content -->
                <div class="container">
                    
                    <!-- Section 1: Cinema Table -->
                    <div class="content-card mb-4">
                        <div class="d-flex justify-content-between align-items-center mb-3">
                            <h3><i class="fas fa-list"></i> All Cinemas</h3>
                            <button type="button" class="btn btn-success" data-bs-toggle="modal" data-bs-target="#addCinemaModal">
                                <i class="fas fa-plus"></i> Add New Cinema
                            </button>
                        </div>

                        <asp:GridView ID="GridViewCinema" runat="server" 
                            AllowPaging="True" 
                            AllowSorting="True" 
                            AutoGenerateColumns="False" 
                            DataKeyNames="CINEMAID"
                            DataSourceID="SqlDataSourceCinema"
                            CssClass="table table-striped table-hover"
                            GridLines="None"
                            PageSize="5"
                            OnRowDeleting="GridViewCinema_RowDeleting">
                            <Columns>
                                <asp:TemplateField HeaderText="Actions">
                                    <ItemTemplate>
                                        <asp:LinkButton ID="btnEdit" runat="server" CommandName="Edit" CssClass="btn btn-sm btn-warning me-1">
                                            <i class="fas fa-edit"></i> Edit
                                        </asp:LinkButton>
                                        <button type="button" class="btn btn-sm btn-danger" 
                                            onclick='confirmDeleteCinema("<%# Eval("CINEMAID") %>", "<%# Eval("CINEMANAME") %>")'>
                                            <i class="fas fa-trash"></i> Delete
                                        </button>
                                    </ItemTemplate>
                                    <EditItemTemplate>
                                        <asp:LinkButton ID="btnUpdate" runat="server" CommandName="Update" CssClass="btn btn-sm btn-success me-1">
                                            <i class="fas fa-check"></i> Update
                                        </asp:LinkButton>
                                        <asp:LinkButton ID="btnCancel" runat="server" CommandName="Cancel" CssClass="btn btn-sm btn-secondary">
                                            <i class="fas fa-times"></i> Cancel
                                        </asp:LinkButton>
                                    </EditItemTemplate>
                                </asp:TemplateField>
                                <asp:BoundField DataField="CINEMAID" HeaderText="Cinema ID" ReadOnly="True" SortExpression="CINEMAID" />
                                <asp:BoundField DataField="CINEMANAME" HeaderText="Name" SortExpression="CINEMANAME" />
                                <asp:BoundField DataField="CINEMALOCATION" HeaderText="Location" SortExpression="CINEMALOCATION" />
                                <asp:BoundField DataField="CONTACTNUMBER" HeaderText="Contact" SortExpression="CONTACTNUMBER" />
                                <asp:BoundField DataField="OPENINGTIME" HeaderText="Opening Time" SortExpression="OPENINGTIME" DataFormatString="{0:HH:mm}" HtmlEncode="False" />
                            </Columns>
                            <PagerStyle CssClass="pagination-ys" HorizontalAlign="Center" />
                            <HeaderStyle CssClass="table-warning" />
                        </asp:GridView>
                    </div>

                    <!-- Section 2: Hall Table -->
                    <div class="content-card mb-4">
                        <div class="d-flex justify-content-between align-items-center mb-3">
                            <h3><i class="fas fa-list"></i> All Halls</h3>
                            <button type="button" class="btn btn-success" data-bs-toggle="modal" data-bs-target="#addHallModal">
                                <i class="fas fa-plus"></i> Add New Hall
                            </button>
                        </div>

                        <asp:GridView ID="GridViewHall" runat="server" 
                            AllowPaging="True" 
                            AllowSorting="True" 
                            AutoGenerateColumns="False" 
                            DataKeyNames="HALLID"
                            DataSourceID="SqlDataSourceHall"
                            CssClass="table table-striped table-hover"
                            GridLines="None"
                            PageSize="5"
                            OnRowDeleting="GridViewHall_RowDeleting">
                            <Columns>
                                <asp:TemplateField HeaderText="Actions">
                                    <ItemTemplate>
                                        <asp:LinkButton ID="btnEdit" runat="server" CommandName="Edit" CssClass="btn btn-sm btn-warning me-1">
                                            <i class="fas fa-edit"></i> Edit
                                        </asp:LinkButton>
                                        <button type="button" class="btn btn-sm btn-danger" 
                                            onclick='confirmDeleteHall("<%# Eval("HALLID") %>", "<%# Eval("HALLNAME") %>")'>
                                            <i class="fas fa-trash"></i> Delete
                                        </button>
                                    </ItemTemplate>
                                    <EditItemTemplate>
                                        <asp:LinkButton ID="btnUpdate" runat="server" CommandName="Update" CssClass="btn btn-sm btn-success me-1">
                                            <i class="fas fa-check"></i> Update
                                        </asp:LinkButton>
                                        <asp:LinkButton ID="btnCancel" runat="server" CommandName="Cancel" CssClass="btn btn-sm btn-secondary">
                                            <i class="fas fa-times"></i> Cancel
                                        </asp:LinkButton>
                                    </EditItemTemplate>
                                </asp:TemplateField>
                                <asp:BoundField DataField="HALLID" HeaderText="Hall ID" ReadOnly="True" SortExpression="HALLID" />
                                <asp:BoundField DataField="HALLNAME" HeaderText="Hall Name" SortExpression="HALLNAME" />
                                <asp:BoundField DataField="HALLNUMBER" HeaderText="Hall #" SortExpression="HALLNUMBER" />
                                <asp:BoundField DataField="HALLTYPE" HeaderText="Type" SortExpression="HALLTYPE" />
                                <asp:BoundField DataField="HALLCAPACITY" HeaderText="Capacity" SortExpression="HALLCAPACITY" />
                            </Columns>
                            <PagerStyle CssClass="pagination-ys" HorizontalAlign="Center" />
                            <HeaderStyle CssClass="table-success" />
                        </asp:GridView>
                    </div>

                    <!-- Section 3: Combined Theater-Hall Table -->
                    <div class="content-card">
                        <div class="d-flex justify-content-between align-items-center mb-3">
                            <h3><i class="fas fa-map-marked-alt"></i> Theater-Hall Details </h3>
                            <button type="button" class="btn btn-info text-white" data-bs-toggle="modal" data-bs-target="#addRelationModal">
                                <i class="fas fa-plus"></i> Add New Entry
                            </button>
                        </div>

                        <!-- NOTE: Edit Button is completely removed here -->
                        <asp:GridView ID="GridView1" runat="server" 
                            AllowPaging="True" 
                            AllowSorting="True" 
                            AutoGenerateColumns="False" 
                            DataKeyNames="RELATIONID"
                            DataSourceID="SqlDataSource1"
                            CssClass="table table-striped table-hover"
                            GridLines="None"
                            PageSize="5"
                            OnRowDeleting="GridView1_RowDeleting">
                            <Columns>
                                <asp:TemplateField HeaderText="Actions">
                                    <ItemTemplate>
                                        <button type="button" class="btn btn-sm btn-danger" 
                                            onclick='confirmDeleteRelation("<%# Eval("RELATIONID") %>", "<%# Eval("CINEMANAME") %> - <%# Eval("HALLNAME") %>")'>
                                            <i class="fas fa-unlink"></i> Delete
                                        </button>
                                    </ItemTemplate>
                                </asp:TemplateField>
                                <asp:BoundField DataField="CINEMANAME" HeaderText="Theater Name" SortExpression="CINEMANAME" ReadOnly="True" />
                                <asp:BoundField DataField="CINEMALOCATION" HeaderText="City/Location" SortExpression="CINEMALOCATION" ReadOnly="True" />
                                <asp:BoundField DataField="CONTACTNUMBER" HeaderText="Contact" SortExpression="CONTACTNUMBER" ReadOnly="True" />
                                <asp:BoundField DataField="OPENINGTIME" HeaderText="Opening Time" SortExpression="OPENINGTIME" DataFormatString="{0:HH:mm}" HtmlEncode="False" ReadOnly="True" />
                                <asp:BoundField DataField="HALLNAME" HeaderText="Hall Name" SortExpression="HALLNAME" ReadOnly="True" />
                                <asp:BoundField DataField="HALLNUMBER" HeaderText="Hall #" SortExpression="HALLNUMBER" ReadOnly="True" />
                                <asp:BoundField DataField="HALLTYPE" HeaderText="Hall Type" SortExpression="HALLTYPE" ReadOnly="True" />
                                <asp:BoundField DataField="HALLCAPACITY" HeaderText="Capacity" SortExpression="HALLCAPACITY" ReadOnly="True" />
                            </Columns>
                            <PagerStyle CssClass="pagination-ys" HorizontalAlign="Center" />
                            <HeaderStyle CssClass="table-info" />
                            <EmptyDataTemplate>
                                <div class="alert alert-info text-center" role="alert">
                                    <i class="fas fa-info-circle fa-3x mb-3"></i>
                                    <h5>No Theater-Hall Data Found</h5>
                                    <p>Start by adding entries using the button above.</p>
                                </div>
                            </EmptyDataTemplate>
                        </asp:GridView>
                    </div>

                </div>
            </ContentTemplate>
        </asp:UpdatePanel>

        <!-- SqlDataSource for Cinema -->
        <asp:SqlDataSource ID="SqlDataSourceCinema" runat="server" 
            ConnectionString="<%$ ConnectionStrings:ConnectionString %>" 
            ProviderName="<%$ ConnectionStrings:ConnectionString.ProviderName %>" 
            SelectCommand="SELECT CINEMAID, CINEMANAME, CINEMALOCATION, CONTACTNUMBER, OPENINGTIME FROM CINEMA ORDER BY CINEMAID"
            UpdateCommand="UPDATE &quot;CINEMA&quot; SET &quot;CINEMANAME&quot; = :CINEMANAME, &quot;CINEMALOCATION&quot; = :CINEMALOCATION, &quot;CONTACTNUMBER&quot; = :CONTACTNUMBER WHERE &quot;CINEMAID&quot; = :CINEMAID">
            <UpdateParameters>
                <asp:Parameter Name="CINEMANAME" Type="String" />
                <asp:Parameter Name="CINEMALOCATION" Type="String" />
                <asp:Parameter Name="CONTACTNUMBER" Type="String" />
                <asp:Parameter Name="CINEMAID" Type="Decimal" />
            </UpdateParameters>
        </asp:SqlDataSource>

        <!-- SqlDataSource for Hall -->
        <asp:SqlDataSource ID="SqlDataSourceHall" runat="server" 
            ConnectionString="<%$ ConnectionStrings:ConnectionString %>" 
            ProviderName="<%$ ConnectionStrings:ConnectionString.ProviderName %>" 
            SelectCommand="SELECT HALLID, HALLNAME, HALLNUMBER, HALLTYPE, HALLCAPACITY FROM HALL ORDER BY HALLID"
            UpdateCommand="UPDATE &quot;HALL&quot; SET &quot;HALLNAME&quot; = :HALLNAME, &quot;HALLNUMBER&quot; = :HALLNUMBER, &quot;HALLTYPE&quot; = :HALLTYPE, &quot;HALLCAPACITY&quot; = :HALLCAPACITY WHERE &quot;HALLID&quot; = :HALLID">
            <UpdateParameters>
                <asp:Parameter Name="HALLNAME" Type="String" />
                <asp:Parameter Name="HALLNUMBER" Type="String" />
                <asp:Parameter Name="HALLTYPE" Type="String" />
                <asp:Parameter Name="HALLCAPACITY" Type="Decimal" />
                <asp:Parameter Name="HALLID" Type="Decimal" />
            </UpdateParameters>
        </asp:SqlDataSource>

        <!-- SqlDataSource for Combined View -->
        <asp:SqlDataSource ID="SqlDataSource1" runat="server" 
            ConnectionString="<%$ ConnectionStrings:ConnectionString %>" 
            ProviderName="<%$ ConnectionStrings:ConnectionString.ProviderName %>" 
            SelectCommand="SELECT 
                HT.ROWID as RELATIONID,
                C.CINEMAID,
                C.CINEMANAME, 
                C.CINEMALOCATION, 
                C.CONTACTNUMBER, 
                C.OPENINGTIME,
                H.HALLID,
                H.HALLNAME, 
                H.HALLNUMBER, 
                H.HALLTYPE, 
                H.HALLCAPACITY
            FROM HALL_TABLE HT
            INNER JOIN CINEMA C ON HT.CINEMAID = C.CINEMAID
            INNER JOIN HALL H ON HT.HALLID = H.HALLID
            ORDER BY C.CINEMANAME, H.HALLNUMBER">
        </asp:SqlDataSource>

        <!-- Add Cinema Modal -->
        <div class="modal fade" id="addCinemaModal" tabindex="-1" aria-labelledby="addCinemaModalLabel" aria-hidden="true">
            <div class="modal-dialog">
                <div class="modal-content">
                    <div class="modal-header bg-warning text-dark">
                        <h5 class="modal-title" id="addCinemaModalLabel">
                            <i class="fas fa-building"></i> Add New Cinema
                        </h5>
                        <button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Close"></button>
                    </div>
                    <div class="modal-body">
                        <div class="mb-3">
                            <label for="txtCinemaId" class="form-label">Cinema ID</label>
                            <asp:TextBox ID="txtCinemaId" runat="server" CssClass="form-control" placeholder="Enter Cinema ID" />
                            <asp:RequiredFieldValidator ID="rfvCinemaId" runat="server" ControlToValidate="txtCinemaId"
                                ErrorMessage="Cinema ID is required" CssClass="text-danger" Display="Dynamic" ValidationGroup="AddCinema" />
                            <asp:RegularExpressionValidator ID="revCinemaId" runat="server" ControlToValidate="txtCinemaId"
                                ErrorMessage="Cinema ID must be numeric only" CssClass="text-danger" Display="Dynamic"
                                ValidationExpression="^\d+$" ValidationGroup="AddCinema" />
                        </div>
                        <div class="mb-3">
                            <label for="txtCinemaName" class="form-label">Cinema Name</label>
                            <asp:TextBox ID="txtCinemaName" runat="server" CssClass="form-control" placeholder="Enter Cinema Name" />
                            <asp:RequiredFieldValidator ID="rfvCinemaName" runat="server" ControlToValidate="txtCinemaName"
                                ErrorMessage="Cinema Name is required" CssClass="text-danger" Display="Dynamic" ValidationGroup="AddCinema" />
                            <asp:RegularExpressionValidator ID="revCinemaName" runat="server" ControlToValidate="txtCinemaName"
                                ErrorMessage="Cinema Name must contain only letters and spaces" CssClass="text-danger" Display="Dynamic"
                                ValidationExpression="^[a-zA-Z\s]+$" ValidationGroup="AddCinema" />
                        </div>
                        <div class="mb-3">
                            <label for="txtCinemaLocation" class="form-label">Location</label>
                            <asp:TextBox ID="txtCinemaLocation" runat="server" CssClass="form-control" placeholder="Enter City/Location" />
                            <asp:RequiredFieldValidator ID="rfvCinemaLocation" runat="server" ControlToValidate="txtCinemaLocation"
                                ErrorMessage="Location is required" CssClass="text-danger" Display="Dynamic" ValidationGroup="AddCinema" />
                        </div>
                        <div class="mb-3">
                            <label for="txtContactNumber" class="form-label">Contact Number</label>
                            <asp:TextBox ID="txtContactNumber" runat="server" CssClass="form-control" placeholder="Enter 10-digit Phone Number" MaxLength="10" />
                            <asp:RequiredFieldValidator ID="rfvContactNumber" runat="server" ControlToValidate="txtContactNumber"
                                ErrorMessage="Contact Number is required" CssClass="text-danger" Display="Dynamic" ValidationGroup="AddCinema" />
                            <asp:RegularExpressionValidator ID="revContactNumber" runat="server" ControlToValidate="txtContactNumber"
                                ErrorMessage="Contact Number must be exactly 10 digits" CssClass="text-danger" Display="Dynamic"
                                ValidationExpression="^[0-9]{10}$" ValidationGroup="AddCinema" />
                        </div>
                        <div class="mb-3">
                            <label for="txtOpeningTime" class="form-label">Opening Time</label>
                            <asp:TextBox ID="txtOpeningTime" runat="server" CssClass="form-control" TextMode="Time" />
                            <asp:RequiredFieldValidator ID="rfvOpeningTime" runat="server" ControlToValidate="txtOpeningTime"
                                ErrorMessage="Opening Time is required" CssClass="text-danger" Display="Dynamic" ValidationGroup="AddCinema" />
                        </div>
                        <asp:Label ID="lblCinemaMessage" runat="server" CssClass="text-success" />
                    </div>
                    <div class="modal-footer">
                        <button type="button" class="btn btn-secondary" data-bs-dismiss="modal">
                            <i class="fas fa-times"></i> Cancel
                        </button>
                        <asp:Button ID="btnAddCinema" runat="server" Text="Add Cinema" CssClass="btn btn-success" 
                            OnClick="btnAddCinema_Click" ValidationGroup="AddCinema" />
                    </div>
                </div>
            </div>
        </div>

        <!-- Add Hall Modal -->
        <div class="modal fade" id="addHallModal" tabindex="-1" aria-labelledby="addHallModalLabel" aria-hidden="true">
            <div class="modal-dialog">
                <div class="modal-content">
                    <div class="modal-header bg-success text-white">
                        <h5 class="modal-title" id="addHallModalLabel">
                            <i class="fas fa-door-open"></i> Add New Hall
                        </h5>
                        <button type="button" class="btn-close btn-close-white" data-bs-dismiss="modal" aria-label="Close"></button>
                    </div>
                    <div class="modal-body">
                        <div class="mb-3">
                            <label for="txtHallId" class="form-label">Hall ID</label>
                            <asp:TextBox ID="txtHallId" runat="server" CssClass="form-control" placeholder="Enter Hall ID" />
                            <asp:RequiredFieldValidator ID="rfvHallId" runat="server" ControlToValidate="txtHallId"
                                ErrorMessage="Hall ID is required" CssClass="text-danger" Display="Dynamic" ValidationGroup="AddHall" />
                            <asp:RegularExpressionValidator ID="revHallId" runat="server" ControlToValidate="txtHallId"
                                ErrorMessage="Hall ID must be numeric only" CssClass="text-danger" Display="Dynamic"
                                ValidationExpression="^\d+$" ValidationGroup="AddHall" />
                        </div>
                        <div class="mb-3">
                            <label for="txtHallName" class="form-label">Hall Name</label>
                            <asp:TextBox ID="txtHallName" runat="server" CssClass="form-control" placeholder="Enter Hall Name" />
                            <asp:RequiredFieldValidator ID="rfvHallName" runat="server" ControlToValidate="txtHallName"
                                ErrorMessage="Hall Name is required" CssClass="text-danger" Display="Dynamic" ValidationGroup="AddHall" />
                        </div>
                        <div class="mb-3">
                            <label for="txtHallNumber" class="form-label">Hall Number</label>
                            <asp:TextBox ID="txtHallNumber" runat="server" CssClass="form-control" placeholder="Enter Hall Number (e.g., 1, 2, 3)" />
                            <asp:RequiredFieldValidator ID="rfvHallNumber" runat="server" ControlToValidate="txtHallNumber"
                                ErrorMessage="Hall Number is required" CssClass="text-danger" Display="Dynamic" ValidationGroup="AddHall" />
                            <asp:RegularExpressionValidator ID="revHallNumber" runat="server" ControlToValidate="txtHallNumber"
                                ErrorMessage="Hall Number must be numeric" CssClass="text-danger" Display="Dynamic"
                                ValidationExpression="^\d+$" ValidationGroup="AddHall" />
                        </div>
                        <div class="mb-3">
                            <label for="ddlHallType" class="form-label">Hall Type</label>
                            <asp:DropDownList ID="ddlHallType" runat="server" CssClass="form-select">
                                <asp:ListItem Value="">-- Select Type --</asp:ListItem>
                                <asp:ListItem Value="Standard">Standard</asp:ListItem>
                                <asp:ListItem Value="VIP">VIP</asp:ListItem>
                                <asp:ListItem Value="IMAX">IMAX</asp:ListItem>
                                <asp:ListItem Value="3D">3D</asp:ListItem>
                            </asp:DropDownList>
                            <asp:RequiredFieldValidator ID="rfvHallType" runat="server" ControlToValidate="ddlHallType"
                                ErrorMessage="Hall Type is required" CssClass="text-danger" Display="Dynamic" ValidationGroup="AddHall" InitialValue="" />
                        </div>
                        <div class="mb-3">
                            <label for="txtHallCapacity" class="form-label">Capacity</label>
                            <asp:TextBox ID="txtHallCapacity" runat="server" CssClass="form-control" placeholder="Enter Capacity (e.g., 100)" />
                            <asp:RequiredFieldValidator ID="rfvHallCapacity" runat="server" ControlToValidate="txtHallCapacity"
                                ErrorMessage="Capacity is required" CssClass="text-danger" Display="Dynamic" ValidationGroup="AddHall" />
                            <asp:RegularExpressionValidator ID="revHallCapacity" runat="server" ControlToValidate="txtHallCapacity"
                                ErrorMessage="Capacity must be numeric" CssClass="text-danger" Display="Dynamic"
                                ValidationExpression="^\d+$" ValidationGroup="AddHall" />
                            <asp:RangeValidator ID="rvHallCapacity" runat="server" ControlToValidate="txtHallCapacity"
                                ErrorMessage="Capacity must be between 10 and 1000" CssClass="text-danger" Display="Dynamic"
                                MinimumValue="10" MaximumValue="1000" Type="Integer" ValidationGroup="AddHall" />
                        </div>
                        <asp:Label ID="lblHallMessage" runat="server" CssClass="text-success" />
                    </div>
                    <div class="modal-footer">
                        <button type="button" class="btn btn-secondary" data-bs-dismiss="modal">
                            <i class="fas fa-times"></i> Cancel
                        </button>
                        <asp:Button ID="btnAddHall" runat="server" Text="Add Hall" CssClass="btn btn-success" 
                            OnClick="btnAddHall_Click" ValidationGroup="AddHall" />
                    </div>
                </div>
            </div>
        </div>

        <!-- Add Entry Modal -->
        <div class="modal fade" id="addRelationModal" tabindex="-1" aria-labelledby="addRelationModalLabel" aria-hidden="true">
            <div class="modal-dialog">
                <div class="modal-content">
                    <div class="modal-header bg-info text-white">
                        <h5 class="modal-title" id="addRelationModalLabel">
                            <i class="fas fa-plus"></i> Add New Entry
                        </h5>
                        <button type="button" class="btn-close btn-close-white" data-bs-dismiss="modal" aria-label="Close"></button>
                    </div>
                    <div class="modal-body">
                        <div class="mb-3">
                            <label for="ddlCinema" class="form-label">Select Theater/Cinema</label>
                            <asp:DropDownList ID="ddlCinema" runat="server" CssClass="form-select" 
                                DataSourceID="SqlDataSourceCinemaList" 
                                DataTextField="CINEMANAME" 
                                DataValueField="CINEMAID">
                            </asp:DropDownList>
                        </div>
                        <div class="mb-3">
                            <label for="ddlHall" class="form-label">Select Hall</label>
                            <asp:DropDownList ID="ddlHall" runat="server" CssClass="form-select" 
                                DataSourceID="SqlDataSourceHallList" 
                                DataTextField="HALLNAME" 
                                DataValueField="HALLID">
                            </asp:DropDownList>
                        </div>
                        <asp:Label ID="lblRelationMessage" runat="server" CssClass="text-success" />
                    </div>
                    <div class="modal-footer">
                        <button type="button" class="btn btn-secondary" data-bs-dismiss="modal">
                            <i class="fas fa-times"></i> Cancel
                        </button>
                        <asp:Button ID="btnAddEntry" runat="server" Text="Add Entry" CssClass="btn btn-info text-white" 
                            OnClick="btnAddEntry_Click" />
                    </div>
                </div>
            </div>
        </div>

        <!-- SqlDataSource for Dropdowns -->
        <asp:SqlDataSource ID="SqlDataSourceCinemaList" runat="server" 
            ConnectionString="<%$ ConnectionStrings:ConnectionString %>" 
            ProviderName="<%$ ConnectionStrings:ConnectionString.ProviderName %>" 
            SelectCommand="SELECT CINEMAID, CINEMANAME FROM CINEMA ORDER BY CINEMANAME">
        </asp:SqlDataSource>

        <asp:SqlDataSource ID="SqlDataSourceHallList" runat="server" 
            ConnectionString="<%$ ConnectionStrings:ConnectionString %>" 
            ProviderName="<%$ ConnectionStrings:ConnectionString.ProviderName %>" 
            SelectCommand="SELECT HALLID, HALLNAME FROM HALL ORDER BY HALLNAME">
        </asp:SqlDataSource>

        <!-- Hidden fields for delete operations -->
        <asp:HiddenField ID="hdnDeleteCinemaId" runat="server" />
        <asp:Button ID="btnHiddenDeleteCinema" runat="server" style="display:none;" OnClick="btnHiddenDeleteCinema_Click" />

        <asp:HiddenField ID="hdnDeleteHallId" runat="server" />
        <asp:Button ID="btnHiddenDeleteHall" runat="server" style="display:none;" OnClick="btnHiddenDeleteHall_Click" />

        <asp:HiddenField ID="hdnDeleteRelationId" runat="server" />
        <asp:Button ID="btnHiddenDeleteRelation" runat="server" style="display:none;" OnClick="btnHiddenDeleteRelation_Click" />

        <!-- Delete Confirmation Popup for Cinema -->
        <div class="popup-overlay" id="deleteCinemaPopup">
            <div class="popup-box">
                <div class="popup-icon">
                    <i class="fas fa-exclamation-triangle"></i>
                </div>
                <div class="popup-title">Delete Cinema?</div>
                <div class="popup-message">
                    Are you sure you want to delete cinema <strong id="deleteCinemaName"></strong>?
                    <br/><br/>
                    <strong class="text-danger">WARNING:</strong> This will permanently delete ALL associated Halls, Shows, and Tickets. This action cannot be undone.
                </div>
                <button class="popup-btn cancel" onclick="closeDeleteCinemaPopup()">
                    <i class="fas fa-times"></i> Cancel
                </button>
                <button class="popup-btn confirm-yes" onclick="proceedDeleteCinema()">
                    <i class="fas fa-trash"></i> Yes, Delete
                </button>
            </div>
        </div>

        <!-- Delete Confirmation Popup for Hall -->
        <div class="popup-overlay" id="deleteHallPopup">
            <div class="popup-box">
                <div class="popup-icon">
                    <i class="fas fa-exclamation-triangle"></i>
                </div>
                <div class="popup-title">Delete Hall?</div>
                <div class="popup-message">
                    Are you sure you want to delete hall <strong id="deleteHallName"></strong>?
                    <br/><br/>
                    <strong class="text-danger">WARNING:</strong> This will permanently delete ALL associated Shows and Tickets. This action cannot be undone.
                </div>
                <button class="popup-btn cancel" onclick="closeDeleteHallPopup()">
                    <i class="fas fa-times"></i> Cancel
                </button>
                <button class="popup-btn confirm-yes" onclick="proceedDeleteHall()">
                    <i class="fas fa-trash"></i> Yes, Delete
                </button>
            </div>
        </div>

        <!-- Delete Confirmation Popup for Theater-Hall Relation -->
        <div class="popup-overlay" id="deleteRelationPopup">
            <div class="popup-box">
                <div class="popup-icon">
                    <i class="fas fa-exclamation-triangle"></i>
                </div>
                <div class="popup-title">Delete Hall from Cinema?</div>
                <div class="popup-message">
                    Are you sure you want to delete <strong id="deleteRelationName"></strong>?
                    <br/><br/>
                    This will remove the association between the cinema and hall. This action cannot be undone.
                </div>
                <button class="popup-btn cancel" onclick="closeDeleteRelationPopup()">
                    <i class="fas fa-times"></i> Cancel
                </button>
                <button class="popup-btn confirm-yes" onclick="proceedDeleteRelation()">
                    <i class="fas fa-unlink"></i> Yes, Delete
                </button>
            </div>
        </div>

        <!-- Success/Error Result Popup -->
        <div class="popup-overlay" id="resultPopup">
            <div class="popup-box">
                <div class="popup-icon" id="resultIcon">
                    <i id="resultIconClass"></i>
                </div>
                <div class="popup-title" id="resultTitle"></div>
                <div class="popup-message" id="resultMessage"></div>
                <button class="popup-btn" id="resultBtn" onclick="closeResultPopup()">
                    <i class="fas fa-check"></i> OK
                </button>
            </div>
        </div>

    </form>

    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
    <script>
        // ===== CINEMA DELETE FUNCTIONS =====
        function confirmDeleteCinema(cinemaId, cinemaName) {
            console.log('Delete Cinema clicked for ID:', cinemaId, 'Name:', cinemaName);
            document.getElementById('<%=hdnDeleteCinemaId.ClientID %>').value = cinemaId;
            document.getElementById('deleteCinemaName').innerText = cinemaName;
            document.getElementById('deleteCinemaPopup').classList.add('show');
        }

        function closeDeleteCinemaPopup() {
            document.getElementById('deleteCinemaPopup').classList.remove('show');
            document.getElementById('<%=hdnDeleteCinemaId.ClientID %>').value = '';
        }

        function proceedDeleteCinema() {
            document.getElementById('deleteCinemaPopup').classList.remove('show');
            __doPostBack('<%=btnHiddenDeleteCinema.UniqueID %>', '');
        }

        document.getElementById('deleteCinemaPopup').addEventListener('click', function (e) {
            if (e.target === this) closeDeleteCinemaPopup();
        });

        // ===== HALL DELETE FUNCTIONS =====
        function confirmDeleteHall(hallId, hallName) {
            console.log('Delete Hall clicked for ID:', hallId, 'Name:', hallName);
            document.getElementById('<%=hdnDeleteHallId.ClientID %>').value = hallId;
            document.getElementById('deleteHallName').innerText = hallName;
            document.getElementById('deleteHallPopup').classList.add('show');
        }

        function closeDeleteHallPopup() {
            document.getElementById('deleteHallPopup').classList.remove('show');
            document.getElementById('<%=hdnDeleteHallId.ClientID %>').value = '';
        }

        function proceedDeleteHall() {
            document.getElementById('deleteHallPopup').classList.remove('show');
            __doPostBack('<%=btnHiddenDeleteHall.UniqueID %>', '');
        }

        document.getElementById('deleteHallPopup').addEventListener('click', function (e) {
            if (e.target === this) closeDeleteHallPopup();
        });

        // ===== RELATION DELETE FUNCTIONS (Theater-Hall Details) =====
        function confirmDeleteRelation(relationId, relationName) {
            console.log('Delete Relation clicked for ID:', relationId, 'Name:', relationName);
            document.getElementById('<%=hdnDeleteRelationId.ClientID %>').value = relationId;
            document.getElementById('deleteRelationName').innerText = relationName;
            document.getElementById('deleteRelationPopup').classList.add('show');
        }

        function closeDeleteRelationPopup() {
            document.getElementById('deleteRelationPopup').classList.remove('show');
            document.getElementById('<%=hdnDeleteRelationId.ClientID %>').value = '';
        }

        function proceedDeleteRelation() {
            document.getElementById('deleteRelationPopup').classList.remove('show');
            __doPostBack('<%=btnHiddenDeleteRelation.UniqueID %>', '');
        }

        document.getElementById('deleteRelationPopup').addEventListener('click', function (e) {
            if (e.target === this) closeDeleteRelationPopup();
        });

        // ===== SUCCESS/ERROR RESULT POPUP =====
        function showResultPopup(type, title, message) {
            var iconClass = '';
            var btnClass = '';

            if (type === 'success') {
                iconClass = 'fas fa-check-circle';
                btnClass = 'btn-success';
                document.getElementById('resultIcon').className = 'popup-icon success';
            } else if (type === 'error') {
                iconClass = 'fas fa-times-circle';
                btnClass = 'btn-error';
                document.getElementById('resultIcon').className = 'popup-icon error';
            } else if (type === 'warning') {
                iconClass = 'fas fa-exclamation-triangle';
                btnClass = 'btn-success';
                document.getElementById('resultIcon').className = 'popup-icon warning';
            }

            document.getElementById('resultIconClass').className = iconClass;
            document.getElementById('resultTitle').innerText = title;
            document.getElementById('resultMessage').innerText = message;
            document.getElementById('resultBtn').className = 'popup-btn ' + btnClass;
            document.getElementById('resultPopup').classList.add('show');
        }

        function closeResultPopup() {
            document.getElementById('resultPopup').classList.remove('show');
        }

        document.getElementById('resultPopup').addEventListener('click', function (e) {
            if (e.target === this) closeResultPopup();
        });

        // Ensure modals close properly after UpdatePanel refreshes
        var prm = Sys.WebForms.PageRequestManager.getInstance();
        prm.add_endRequest(function () {
            // Rebind any plugins here if necessary
        });
    </script>
</body>
</html>