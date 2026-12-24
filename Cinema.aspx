<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Cinema.aspx.cs" Inherits="Kumari.Cinema" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Cinema Management - Cinema System</title>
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
            background: linear-gradient(135deg, #fa709a 0%, #fee140 100%);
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
                <h1><i class="fas fa-building"></i> Cinema Management</h1>
                <p class="mb-0">Manage all cinema locations and details</p>
            </div>
        </div>

        <!-- Main Content -->
        <div class="container">
            <div class="content-card">
                <div class="d-flex justify-content-between align-items-center mb-4">
                    <h3><i class="fas fa-list"></i> All Cinemas</h3>
                    <div>
                        <!--<a href="Default.aspx" class="btn btn-outline-primary me-2">
                            <i class="fas fa-arrow-left"></i> Back to Dashboard
                        </a>-->
                        <button type="button" class="btn btn-success" data-bs-toggle="modal" data-bs-target="#addCinemaModal">
                            <i class="fas fa-plus"></i> Add New Cinema
                        </button>
                    </div>
                </div>

                <asp:GridView ID="GridView1" runat="server" 
                    AllowPaging="True" 
                    AllowSorting="True" 
                    AutoGenerateColumns="False" 
                    DataKeyNames="CINEMAID" 
                    DataSourceID="SqlDataSource1"
                    CssClass="table table-striped table-hover"
                    GridLines="None"
                    PageSize="15"
                    OnRowDeleting="GridView1_RowDeleting">
                    <Columns>
                        <asp:TemplateField HeaderText="Actions">
                            <ItemTemplate>
                                <asp:LinkButton ID="btnEdit" runat="server" CommandName="Edit" CssClass="btn btn-sm btn-warning me-1">
                                    <i class="fas fa-edit"></i> Edit
                                </asp:LinkButton>
                                <asp:LinkButton ID="btnDelete" runat="server" CommandName="Delete" CssClass="btn btn-sm btn-danger" 
                                    OnClientClick="return confirm('Are you sure you want to delete this cinema?');">
                                    <i class="fas fa-trash"></i> Delete
                                </asp:LinkButton>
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
                        <asp:BoundField DataField="OPENINGTIME" HeaderText="Opening Time" SortExpression="OPENINGTIME" DataFormatString="{0:hh:mm tt}" HtmlEncode="False" />
                    </Columns>
                    <PagerStyle CssClass="pagination-ys" HorizontalAlign="Center" />
                    <HeaderStyle CssClass="table-warning" />
                </asp:GridView>
            </div>
        </div>

        <asp:SqlDataSource ID="SqlDataSource1" runat="server" 
            ConnectionString="<%$ ConnectionStrings:ConnectionString %>" 
            DeleteCommand="DELETE FROM &quot;CINEMA&quot; WHERE &quot;CINEMAID&quot; = :CINEMAID"
            InsertCommand="INSERT INTO &quot;CINEMA&quot; (&quot;CINEMAID&quot;, &quot;CINEMANAME&quot;, &quot;CINEMALOCATION&quot;, &quot;CONTACTNUMBER&quot;, &quot;OPENINGTIME&quot;) VALUES (:CINEMAID, :CINEMANAME, :CINEMALOCATION, :CONTACTNUMBER, :OPENINGTIME)" 
            ProviderName="<%$ ConnectionStrings:ConnectionString.ProviderName %>" 
            SelectCommand="SELECT &quot;CINEMAID&quot;, &quot;CINEMANAME&quot;, &quot;CINEMALOCATION&quot;, &quot;CONTACTNUMBER&quot;, &quot;OPENINGTIME&quot; FROM &quot;CINEMA&quot; ORDER BY &quot;CINEMAID&quot;" 
            UpdateCommand="UPDATE &quot;CINEMA&quot; SET &quot;CINEMANAME&quot; = :CINEMANAME, &quot;CINEMALOCATION&quot; = :CINEMALOCATION, &quot;CONTACTNUMBER&quot; = :CONTACTNUMBER, &quot;OPENINGTIME&quot; = :OPENINGTIME WHERE &quot;CINEMAID&quot; = :CINEMAID">
            <DeleteParameters>
                <asp:Parameter Name="CINEMAID" Type="Decimal" />
            </DeleteParameters>
            <InsertParameters>
                <asp:Parameter Name="CINEMAID" Type="Decimal" />
                <asp:Parameter Name="CINEMANAME" Type="String" />
                <asp:Parameter Name="CINEMALOCATION" Type="String" />
                <asp:Parameter Name="CONTACTNUMBER" Type="String" />
                <asp:Parameter Name="OPENINGTIME" Type="String" />
            </InsertParameters>
            <UpdateParameters>
                <asp:Parameter Name="CINEMANAME" Type="String" />
                <asp:Parameter Name="CINEMALOCATION" Type="String" />
                <asp:Parameter Name="CONTACTNUMBER" Type="String" />
                <asp:Parameter Name="OPENINGTIME" Type="String" />
                <asp:Parameter Name="CINEMAID" Type="Decimal" />
            </UpdateParameters>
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
                        </div>
                        <div class="mb-3">
                            <label for="txtCinemaName" class="form-label">Cinema Name</label>
                            <asp:TextBox ID="txtCinemaName" runat="server" CssClass="form-control" placeholder="Enter Cinema Name" />
                            <asp:RequiredFieldValidator ID="rfvCinemaName" runat="server" ControlToValidate="txtCinemaName" 
                                ErrorMessage="Name is required" CssClass="text-danger" Display="Dynamic" ValidationGroup="AddCinema" />
                        </div>
                        <div class="mb-3">
                            <label for="txtCinemaLocation" class="form-label">Location</label>
                            <asp:TextBox ID="txtCinemaLocation" runat="server" CssClass="form-control" placeholder="Enter Location" />
                            <asp:RequiredFieldValidator ID="rfvCinemaLocation" runat="server" ControlToValidate="txtCinemaLocation" 
                                ErrorMessage="Location is required" CssClass="text-danger" Display="Dynamic" ValidationGroup="AddCinema" />
                        </div>
                        <div class="mb-3">
                            <label for="txtContactNumber" class="form-label">Contact Number</label>
                            <asp:TextBox ID="txtContactNumber" runat="server" CssClass="form-control" placeholder="Enter Contact Number" />
                            <asp:RequiredFieldValidator ID="rfvContactNumber" runat="server" ControlToValidate="txtContactNumber" 
                                ErrorMessage="Contact number is required" CssClass="text-danger" Display="Dynamic" ValidationGroup="AddCinema" />
                        </div>
                        <div class="mb-3">
                            <label for="txtOpeningTime" class="form-label">Opening Time</label>
                            <asp:TextBox ID="txtOpeningTime" runat="server" CssClass="form-control" TextMode="Time" />
                            <asp:RequiredFieldValidator ID="rfvOpeningTime" runat="server" ControlToValidate="txtOpeningTime" 
                                ErrorMessage="Opening time is required" CssClass="text-danger" Display="Dynamic" ValidationGroup="AddCinema" />
                        </div>
                        <asp:Label ID="lblCinemaMessage" runat="server" CssClass="text-success" />
                    </div>
                    <div class="modal-footer">
                        <button type="button" class="btn btn-secondary" data-bs-dismiss="modal">
                            <i class="fas fa-times"></i> Cancel
                        </button>
                        <asp:Button ID="btnAddCinema" runat="server" Text="Add Cinema" CssClass="btn btn-warning" 
                            OnClick="btnAddCinema_Click" ValidationGroup="AddCinema" />
                    </div>
                </div>
            </div>
        </div>

    </form>

    <!-- Bootstrap 5 JS Bundle -->
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
