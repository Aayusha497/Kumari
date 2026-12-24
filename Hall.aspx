<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Hall.aspx.cs" Inherits="Kumari.Hall" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Hall Management - Cinema System</title>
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
                <h1><i class="fas fa-door-open"></i> Hall Management</h1>
                <p class="mb-0">Manage all cinema halls and seating arrangements</p>
            </div>
        </div>

        <!-- Main Content -->
        <div class="container">
            <div class="content-card">
                <div class="d-flex justify-content-between align-items-center mb-4">
                    <h3><i class="fas fa-list"></i> All Halls</h3>
                    <div>
                       <!-- <a href="Default.aspx" class="btn btn-outline-primary me-2">
                            <i class="fas fa-arrow-left"></i> Back to Dashboard
                        </a> -->
                        <button type="button" class="btn btn-success" data-bs-toggle="modal" data-bs-target="#addHallModal">
                            <i class="fas fa-plus"></i> Add New Hall
                        </button>
                    </div>
                </div>

                <asp:GridView ID="GridView1" runat="server" 
                    AllowPaging="True" 
                    AllowSorting="True" 
                    AutoGenerateColumns="False" 
                    DataKeyNames="HALLID" 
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
                                    OnClientClick="return confirm('Are you sure you want to delete this hall?');">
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

                        <asp:BoundField DataField="HALLID" HeaderText="Hall ID" ReadOnly="True" SortExpression="HALLID" />
                        <asp:BoundField DataField="HALLNAME" HeaderText="Name" SortExpression="HALLNAME" />
                        <asp:BoundField DataField="HALLNUMBER" HeaderText="Hall Number" SortExpression="HALLNUMBER" />
                        <asp:BoundField DataField="HALLTYPE" HeaderText="Type" SortExpression="HALLTYPE" />
                        <asp:BoundField DataField="HALLCAPACITY" HeaderText="Capacity" SortExpression="HALLCAPACITY" />
                    </Columns>
                    <PagerStyle CssClass="pagination-ys" HorizontalAlign="Center" />
                    <HeaderStyle CssClass="table-info" />
                </asp:GridView>
            </div>
        </div>

        <asp:SqlDataSource ID="SqlDataSource1" runat="server" 
            ConnectionString="<%$ ConnectionStrings:ConnectionString %>" 
            DeleteCommand="BEGIN 
                BEGIN DELETE FROM Hall_movie_cinema WHERE hallId = :HALLID; EXCEPTION WHEN OTHERS THEN NULL; END;
                BEGIN DELETE FROM Show_movie_cinema_hall WHERE hallId = :HALLID; EXCEPTION WHEN OTHERS THEN NULL; END;
                BEGIN DELETE FROM Show_Table WHERE hallId = :HALLID; EXCEPTION WHEN OTHERS THEN NULL; END;
                BEGIN DELETE FROM Hall_Table WHERE hallId = :HALLID; EXCEPTION WHEN OTHERS THEN NULL; END;
                BEGIN DELETE FROM Ticket_Table WHERE hallId = :HALLID; EXCEPTION WHEN OTHERS THEN NULL; END;
                BEGIN DELETE FROM Show WHERE hallId = :HALLID; EXCEPTION WHEN OTHERS THEN NULL; END;
                DELETE FROM Hall WHERE hallId = :HALLID;
            END;" 
            InsertCommand="INSERT INTO &quot;HALL&quot; (&quot;HALLID&quot;, &quot;HALLNAME&quot;, &quot;HALLNUMBER&quot;, &quot;HALLTYPE&quot;, &quot;HALLCAPACITY&quot;) VALUES (:HALLID, :HALLNAME, :HALLNUMBER, :HALLTYPE, :HALLCAPACITY)" 
            ProviderName="<%$ ConnectionStrings:ConnectionString.ProviderName %>" 
            SelectCommand="SELECT &quot;HALLID&quot;, &quot;HALLNAME&quot;, &quot;HALLNUMBER&quot;, &quot;HALLTYPE&quot;, &quot;HALLCAPACITY&quot; FROM &quot;HALL&quot; ORDER BY &quot;HALLID&quot;" 
            UpdateCommand="UPDATE &quot;HALL&quot; SET &quot;HALLNAME&quot; = :HALLNAME, &quot;HALLNUMBER&quot; = :HALLNUMBER, &quot;HALLTYPE&quot; = :HALLTYPE, &quot;HALLCAPACITY&quot; = :HALLCAPACITY WHERE &quot;HALLID&quot; = :HALLID">
            <DeleteParameters>
                <asp:Parameter Name="HALLID" Type="Decimal" />
            </DeleteParameters>
            <InsertParameters>
                <asp:Parameter Name="HALLID" Type="Decimal" />
                <asp:Parameter Name="HALLNAME" Type="String" />
                <asp:Parameter Name="HALLNUMBER" Type="String" />
                <asp:Parameter Name="HALLTYPE" Type="String" />
                <asp:Parameter Name="HALLCAPACITY" Type="Decimal" />
            </InsertParameters>
            <UpdateParameters>
                <asp:Parameter Name="HALLNAME" Type="String" />
                <asp:Parameter Name="HALLNUMBER" Type="String" />
                <asp:Parameter Name="HALLTYPE" Type="String" />
                <asp:Parameter Name="HALLCAPACITY" Type="Decimal" />
                <asp:Parameter Name="HALLID" Type="Decimal" />
            </UpdateParameters>
        </asp:SqlDataSource>

        <!-- Add Hall Modal -->
        <div class="modal fade" id="addHallModal" tabindex="-1" aria-labelledby="addHallModalLabel" aria-hidden="true">
            <div class="modal-dialog">
                <div class="modal-content">
                    <div class="modal-header bg-info text-white">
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
                        </div>
                        <div class="mb-3">
                            <label for="txtHallName" class="form-label">Hall Name</label>
                            <asp:TextBox ID="txtHallName" runat="server" CssClass="form-control" placeholder="Enter Hall Name" />
                            <asp:RequiredFieldValidator ID="rfvHallName" runat="server" ControlToValidate="txtHallName" 
                                ErrorMessage="Name is required" CssClass="text-danger" Display="Dynamic" ValidationGroup="AddHall" />
                        </div>
                        <div class="mb-3">
                            <label for="txtHallNumber" class="form-label">Hall Number</label>
                            <asp:TextBox ID="txtHallNumber" runat="server" CssClass="form-control" placeholder="Enter Hall Number" />
                            <asp:RequiredFieldValidator ID="rfvHallNumber" runat="server" ControlToValidate="txtHallNumber" 
                                ErrorMessage="Hall number is required" CssClass="text-danger" Display="Dynamic" ValidationGroup="AddHall" />
                        </div>
                        <div class="mb-3">
                            <label for="ddlHallType" class="form-label">Hall Type</label>
                            <asp:DropDownList ID="ddlHallType" runat="server" CssClass="form-select">
                                <asp:ListItem Value="">-- Select Type --</asp:ListItem>
                                <asp:ListItem Value="Standard">Standard</asp:ListItem>
                                <asp:ListItem Value="VIP">VIP</asp:ListItem>
                                <asp:ListItem Value="IMAX">IMAX</asp:ListItem>
                                <asp:ListItem Value="4DX">4DX</asp:ListItem>
                            </asp:DropDownList>
                            <asp:RequiredFieldValidator ID="rfvHallType" runat="server" ControlToValidate="ddlHallType" 
                                ErrorMessage="Type is required" CssClass="text-danger" Display="Dynamic" ValidationGroup="AddHall" InitialValue="" />
                        </div>
                        <div class="mb-3">
                            <label for="txtHallCapacity" class="form-label">Capacity</label>
                            <asp:TextBox ID="txtHallCapacity" runat="server" CssClass="form-control" placeholder="e.g., 150" />
                            <asp:RequiredFieldValidator ID="rfvHallCapacity" runat="server" ControlToValidate="txtHallCapacity" 
                                ErrorMessage="Capacity is required" CssClass="text-danger" Display="Dynamic" ValidationGroup="AddHall" />
                        </div>
                        <asp:Label ID="lblHallMessage" runat="server" CssClass="text-success" />
                    </div>
                    <div class="modal-footer">
                        <button type="button" class="btn btn-secondary" data-bs-dismiss="modal">
                            <i class="fas fa-times"></i> Cancel
                        </button>
                        <asp:Button ID="btnAddHall" runat="server" Text="Add Hall" CssClass="btn btn-info" 
                            OnClick="btnAddHall_Click" ValidationGroup="AddHall" />
                    </div>
                </div>
            </div>
        </div>

    </form>

    <!-- Bootstrap 5 JS Bundle -->
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
