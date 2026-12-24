<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Ticket.aspx.cs" Inherits="Kumari.Ticket" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Ticket Management - Cinema System</title>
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
            background: linear-gradient(135deg, #43e97b 0%, #38f9d7 100%);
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
        /* GridView Edit Mode - Textbox Styling */
        /* Fix Edit Mode Inputs - match TheaterCityHall */
        .table input[type="text"] {
            width: auto !important;
            min-width: 80px;
            max-width: 120px;
            padding: 4px 6px;
            font-size: 12px;
            border: 1px solid #ccc;
            border-radius: 4px;
        }

        /* Keep Bootstrap styling intact */
        .table .form-control {
            width: auto !important;
            display: inline-block;
        }

        /* Edit row clean look */
        .table tbody tr.edit-row {
            background-color: #f5f5f5 !important;
        }

        .table tbody tr.edit-row td {
            padding: 0.5rem;
            vertical-align: middle;
        }

        .popup-overlay { display: none; position: fixed; top: 0; left: 0; width: 100%; height: 100%; background: rgba(0,0,0,0.6); z-index: 9999; justify-content: center; align-items: center; }
        .popup-overlay.show { display: flex; }
        .popup-box { background: white; border-radius: 15px; padding: 40px 30px; text-align: center; max-width: 450px; width: 90%; box-shadow: 0 15px 40px rgba(0,0,0,0.4); animation: popIn 0.3s ease; }
        @keyframes popIn { from { transform: scale(0.7); opacity: 0; } to { transform: scale(1); opacity: 1; } }
        .popup-icon { font-size: 70px; margin-bottom: 20px; }
        .popup-icon.success { color: #28a745; }
        .popup-icon.error { color: #dc3545; }
        .popup-icon.warning { color: #ffc107; }
        .popup-title { font-size: 24px; font-weight: 700; margin-bottom: 10px; color: #333; }
        .popup-message { font-size: 16px; color: #666; margin-bottom: 30px; line-height: 1.5; }
        .popup-btn { padding: 12px 35px; border: none; border-radius: 8px; font-size: 16px; font-weight: 600; cursor: pointer; transition: 0.3s; margin: 0 8px; }
        .popup-btn.btn-success { background: #28a745; color: white; }
        .popup-btn.btn-success:hover { background: #218838; transform: translateY(-2px); box-shadow: 0 4px 12px rgba(40,167,69,0.4); }
        .popup-btn.btn-error { background: #dc3545; color: white; }
        .popup-btn.btn-error:hover { background: #c82333; transform: translateY(-2px); box-shadow: 0 4px 12px rgba(220,53,69,0.4); }
        .popup-btn.confirm-yes { background: #dc3545; color: white; }
        .popup-btn.confirm-yes:hover { background: #c82333; transform: translateY(-2px); box-shadow: 0 4px 12px rgba(220,53,69,0.4); }
        .popup-btn.cancel { background: #6c757d; color: white; }
        .popup-btn.cancel:hover { background: #545b62; transform: translateY(-2px); box-shadow: 0 4px 12px rgba(108,117,125,0.4); }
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
                <h1><i class="fas fa-ticket-alt"></i> Ticket Management</h1>
                <p class="mb-0">Manage all tickets, bookings, and seat assignments</p>
            </div>
        </div>

        <!-- Main Content -->
        <div class="container">
            <div class="content-card">
                <div class="d-flex justify-content-between align-items-center mb-4">
                    <h3><i class="fas fa-list"></i> All Tickets</h3>
                    <div>
                        <!--<a href="Default.aspx" class="btn btn-outline-primary me-2">
                            <i class="fas fa-arrow-left"></i> Back to Dashboard
                        </a>-->
                        <button type="button" class="btn btn-success" data-bs-toggle="modal" data-bs-target="#addTicketModal">
                            <i class="fas fa-plus"></i> Add New Ticket
                        </button>
                    </div>
                </div>

                <asp:GridView ID="GridView1" runat="server" 
                    AllowPaging="True" 
                    AllowSorting="True" 
                    AutoGenerateColumns="False" 
                    DataKeyNames="TICKETID" 
                    DataSourceID="SqlDataSource1"
                    CssClass="table table-striped table-hover"
                    GridLines="None"
                    PageSize="10"
                    OnRowEditing="GridView1_RowEditing"
                    OnRowUpdating="GridView1_RowUpdating"
                    OnRowCancelingEdit="GridView1_RowCancelingEdit"
                    OnRowDataBound="GridView1_RowDataBound">
                    <Columns>
                        <asp:TemplateField HeaderText="Actions">
                            <ItemTemplate>
                                <asp:LinkButton ID="btnEdit" runat="server" CommandName="Edit" CssClass="btn btn-sm btn-warning me-1">
                                    <i class="fas fa-edit"></i> Edit
                                </asp:LinkButton>
                                <button type="button" class="btn btn-sm btn-danger" 
                                    onclick='confirmDelete("<%# Eval("TICKETID") %>", "Ticket #<%# Eval("TICKETID") %> - <%# Eval("SEATNUMBER") %>")'>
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

                        <%-- Ticket ID (Read-Only) --%>
                        <asp:TemplateField HeaderText="Ticket ID" SortExpression="TICKETID">
                            <ItemTemplate>
                                <%# Eval("TICKETID") %>
                            </ItemTemplate>
                            <EditItemTemplate>
                                <%# Eval("TICKETID") %>
                            </EditItemTemplate>
                        </asp:TemplateField>

                        <%-- Username (Read-Only) --%>
                        <asp:TemplateField HeaderText="User" SortExpression="USERNAME">
                            <ItemTemplate>
                                <%# Eval("USERNAME") %>
                            </ItemTemplate>
                            <EditItemTemplate>
                                <%# Eval("USERNAME") %>
                            </EditItemTemplate>
                        </asp:TemplateField>

                        <%-- Movie Title (Read-Only) --%>
                        <asp:TemplateField HeaderText="Movie" SortExpression="MOVIETITLE">
                            <ItemTemplate>
                                <%# Eval("MOVIETITLE") %>
                            </ItemTemplate>
                            <EditItemTemplate>
                                <%# Eval("MOVIETITLE") %>
                            </EditItemTemplate>
                        </asp:TemplateField>

                        <%-- Cinema Name (Read-Only) --%>
                        <asp:TemplateField HeaderText="Cinema" SortExpression="CINEMANAME">
                            <ItemTemplate>
                                <%# Eval("CINEMANAME") %>
                            </ItemTemplate>
                            <EditItemTemplate>
                                <%# Eval("CINEMANAME") %>
                            </EditItemTemplate>
                        </asp:TemplateField>

                        <%-- Hall Name (Read-Only) --%>
                        <asp:TemplateField HeaderText="Hall" SortExpression="HALLNAME">
                            <ItemTemplate>
                                <%# Eval("HALLNAME") %>
                            </ItemTemplate>
                            <EditItemTemplate>
                                <%# Eval("HALLNAME") %>
                            </EditItemTemplate>
                        </asp:TemplateField>

                        <%-- Show Date (Read-Only) --%>
                        <asp:TemplateField HeaderText="Show Date" SortExpression="SHOWDATE">
                            <ItemTemplate>
                                <%# Eval("SHOWDATE", "{0:MM/dd/yyyy}") %>
                            </ItemTemplate>
                            <EditItemTemplate>
                                <%# Eval("SHOWDATE", "{0:MM/dd/yyyy}") %>
                            </EditItemTemplate>
                        </asp:TemplateField>

                        <%-- Start Time (Read-Only) --%>
                        <asp:TemplateField HeaderText="Start Time" SortExpression="STARTTIME">
                            <ItemTemplate>
                                <%# Eval("STARTTIME") %>
                            </ItemTemplate>
                            <EditItemTemplate>
                                <%# Eval("STARTTIME") %>
                            </EditItemTemplate>
                        </asp:TemplateField>

                        <%-- Seat Number (Editable) --%>
                        <asp:TemplateField HeaderText="Seat" SortExpression="SEATNUMBER">
                            <ItemTemplate>
                                <%# Eval("SEATNUMBER") %>
                            </ItemTemplate>
                            <EditItemTemplate>
                                <asp:TextBox ID="txtSeatNumber" runat="server" Text='<%# Bind("SEATNUMBER") %>' CssClass="form-control form-control-sm"></asp:TextBox>
                            </EditItemTemplate>
                        </asp:TemplateField>

                        <%-- Ticket Type (Editable) --%>
                        <asp:TemplateField HeaderText="Type" SortExpression="TICKETTYPE">
                            <ItemTemplate>
                                <%# Eval("TICKETTYPE") %>
                            </ItemTemplate>
                            <EditItemTemplate>
                                <asp:TextBox ID="txtTicketType" runat="server" Text='<%# Bind("TICKETTYPE") %>' CssClass="form-control form-control-sm"></asp:TextBox>
                            </EditItemTemplate>
                        </asp:TemplateField>

                        <%-- Ticket Price (Editable) --%>
                        <asp:TemplateField HeaderText="Price" SortExpression="TICKETPRICE">
                            <ItemTemplate>
                                <%# Eval("TICKETPRICE", "Rs. {0:F2}") %>
                            </ItemTemplate>
                            <EditItemTemplate>
                                <asp:TextBox ID="txtTicketPrice" runat="server" Text='<%# Bind("TICKETPRICE") %>' CssClass="form-control form-control-sm"></asp:TextBox>
                            </EditItemTemplate>
                        </asp:TemplateField>

                        <%-- Ticket Status (Editable) --%>
                        <asp:TemplateField HeaderText="Status" SortExpression="TICKETSTATUS">
                            <ItemTemplate>
                                <%# Eval("TICKETSTATUS") %>
                            </ItemTemplate>
                            <EditItemTemplate>
                                <asp:TextBox ID="txtTicketStatus" runat="server" Text='<%# Bind("TICKETSTATUS") %>' CssClass="form-control form-control-sm"></asp:TextBox>
                            </EditItemTemplate>
                        </asp:TemplateField>
                    </Columns>
                    <PagerStyle CssClass="pagination-ys" HorizontalAlign="Center" />
                    <HeaderStyle CssClass="table-success" />
                </asp:GridView>
            </div>
        </div>

        <asp:SqlDataSource ID="SqlDataSource1" runat="server" 
            ConnectionString="<%$ ConnectionStrings:ConnectionString %>" 
            DeleteCommand="BEGIN 
                BEGIN DELETE FROM User_Ticket WHERE ticketId = :TICKETID; EXCEPTION WHEN OTHERS THEN NULL; END;
                BEGIN DELETE FROM Ticket_Table WHERE ticketId = :TICKETID; EXCEPTION WHEN OTHERS THEN NULL; END;
                DELETE FROM Ticket WHERE ticketId = :TICKETID;
            END;" 
            UpdateCommand="UPDATE &quot;TICKET&quot; SET &quot;TICKETPRICE&quot; = :TICKETPRICE, &quot;TICKETSTATUS&quot; = :TICKETSTATUS, &quot;SEATNUMBER&quot; = :SEATNUMBER, &quot;TICKETTYPE&quot; = :TICKETTYPE WHERE &quot;TICKETID&quot; = :TICKETID"
            ProviderName="<%$ ConnectionStrings:ConnectionString.ProviderName %>" 
            SelectCommand="SELECT T.TICKETID, U.USERNAME, M.MOVIETITLE, C.CINEMANAME, H.HALLNAME, S.SHOWDATE, S.STARTTIME, T.SEATNUMBER, T.TICKETTYPE, T.TICKETPRICE, T.TICKETSTATUS FROM TICKET_TABLE TT INNER JOIN TICKET T ON TT.TICKETID = T.TICKETID INNER JOIN USERS U ON TT.USERID = U.USERID INNER JOIN MOVIE M ON TT.MOVIEID = M.MOVIEID INNER JOIN CINEMA C ON TT.CINEMAID = C.CINEMAID INNER JOIN HALL H ON TT.HALLID = H.HALLID INNER JOIN SHOW S ON TT.SHOWID = S.SHOWID WHERE T.TICKETSTATUS IN ('Booked', 'Paid') ORDER BY T.TICKETID ASC">
            <DeleteParameters>
                <asp:Parameter Name="TICKETID" Type="Decimal" />
            </DeleteParameters>
            <UpdateParameters>
                <asp:Parameter Name="TICKETPRICE" Type="Decimal" />
                <asp:Parameter Name="TICKETSTATUS" Type="String" />
                <asp:Parameter Name="SEATNUMBER" Type="String" />
                <asp:Parameter Name="TICKETTYPE" Type="String" />
                <asp:Parameter Name="TICKETID" Type="Decimal" />
            </UpdateParameters>
        </asp:SqlDataSource>

        <!-- Data Sources for Cascading Dropdowns -->
        <asp:SqlDataSource ID="SqlDataSourceUsers" runat="server" 
            ConnectionString="<%$ ConnectionStrings:ConnectionString %>" 
            ProviderName="<%$ ConnectionStrings:ConnectionString.ProviderName %>" 
            SelectCommand="SELECT USERID, USERNAME FROM USERS ORDER BY USERNAME ASC">
        </asp:SqlDataSource>

        <asp:SqlDataSource ID="SqlDataSourceMovies" runat="server" 
            ConnectionString="<%$ ConnectionStrings:ConnectionString %>" 
            ProviderName="<%$ ConnectionStrings:ConnectionString.ProviderName %>" 
            SelectCommand="SELECT MOVIEID, MOVIETITLE FROM MOVIE ORDER BY MOVIETITLE ASC">
        </asp:SqlDataSource>

        <asp:SqlDataSource ID="SqlDataSourceCinemas" runat="server" 
            ConnectionString="<%$ ConnectionStrings:ConnectionString %>" 
            ProviderName="<%$ ConnectionStrings:ConnectionString.ProviderName %>" 
            SelectCommand="SELECT DISTINCT C.CINEMAID, C.CINEMANAME FROM CINEMA C INNER JOIN SHOW_MOVIE_CINEMA_HALL SMCH ON C.CINEMAID = SMCH.CINEMAID WHERE SMCH.MOVIEID = :MOVIEID ORDER BY C.CINEMANAME ASC">
            <SelectParameters>
                <asp:ControlParameter Name="MOVIEID" ControlID="ddlMovie" PropertyName="SelectedValue" Type="Int32" />
            </SelectParameters>
        </asp:SqlDataSource>

        <asp:SqlDataSource ID="SqlDataSourceHalls" runat="server" 
            ConnectionString="<%$ ConnectionStrings:ConnectionString %>" 
            ProviderName="<%$ ConnectionStrings:ConnectionString.ProviderName %>" 
            SelectCommand="SELECT DISTINCT H.HALLID, H.HALLNAME FROM HALL H INNER JOIN SHOW_MOVIE_CINEMA_HALL SMCH ON H.HALLID = SMCH.HALLID WHERE SMCH.MOVIEID = :MOVIEID AND SMCH.CINEMAID = :CINEMAID ORDER BY H.HALLNAME ASC">
            <SelectParameters>
                <asp:ControlParameter Name="MOVIEID" ControlID="ddlMovie" PropertyName="SelectedValue" Type="Int32" />
                <asp:ControlParameter Name="CINEMAID" ControlID="ddlCinema" PropertyName="SelectedValue" Type="Int32" />
            </SelectParameters>
        </asp:SqlDataSource>

        <asp:SqlDataSource ID="SqlDataSourceShows" runat="server" 
            ConnectionString="<%$ ConnectionStrings:ConnectionString %>" 
            ProviderName="<%$ ConnectionStrings:ConnectionString.ProviderName %>" 
            SelectCommand="SELECT S.SHOWID, TO_CHAR(S.SHOWDATE, 'DD-MON-YYYY') || ' ' || S.STARTTIME AS SHOWINFO FROM SHOW S INNER JOIN SHOW_MOVIE_CINEMA_HALL SMCH ON S.SHOWID = SMCH.SHOWID WHERE SMCH.MOVIEID = :MOVIEID AND SMCH.CINEMAID = :CINEMAID AND SMCH.HALLID = :HALLID ORDER BY S.SHOWDATE ASC, S.STARTTIME ASC">
            <SelectParameters>
                <asp:ControlParameter Name="MOVIEID" ControlID="ddlMovie" PropertyName="SelectedValue" Type="Int32" />
                <asp:ControlParameter Name="CINEMAID" ControlID="ddlCinema" PropertyName="SelectedValue" Type="Int32" />
                <asp:ControlParameter Name="HALLID" ControlID="ddlHall" PropertyName="SelectedValue" Type="Int32" />
            </SelectParameters>
        </asp:SqlDataSource>

        <!-- Add Ticket Modal -->
        <div class="modal fade" id="addTicketModal" tabindex="-1" aria-labelledby="addTicketModalLabel" aria-hidden="true">
            <div class="modal-dialog modal-lg">
                <div class="modal-content">
                    <div class="modal-header bg-success text-white">
                        <h5 class="modal-title" id="addTicketModalLabel">
                            <i class="fas fa-ticket-alt"></i> Add New Ticket
                        </h5>
                        <button type="button" class="btn-close btn-close-white" data-bs-dismiss="modal" aria-label="Close"></button>
                    </div>
                    <div class="modal-body">
                        <asp:UpdatePanel ID="UpdatePanel1" runat="server" UpdateMode="Conditional">
                            <ContentTemplate>
                                <!-- Step 1: User Selection -->
                                <div class="mb-3">
                                    <label for="ddlUser" class="form-label"><strong>1. Select User</strong></label>
                                    <asp:DropDownList ID="ddlUser" runat="server" CssClass="form-select" 
                                        DataSourceID="SqlDataSourceUsers" DataTextField="USERNAME" DataValueField="USERID"
                                        AppendDataBoundItems="True">
                                        <asp:ListItem Value="">-- Select User --</asp:ListItem>
                                    </asp:DropDownList>
                                    <asp:RequiredFieldValidator ID="rfvUser" runat="server" ControlToValidate="ddlUser" 
                                        ErrorMessage="User is required" CssClass="text-danger" Display="Dynamic" ValidationGroup="AddTicket" InitialValue="" />
                                </div>

                                <!-- Step 2: Movie Selection -->
                                <div class="mb-3">
                                    <label for="ddlMovie" class="form-label"><strong>2. Select Movie</strong></label>
                                    <asp:DropDownList ID="ddlMovie" runat="server" CssClass="form-select" 
                                        DataSourceID="SqlDataSourceMovies" DataTextField="MOVIETITLE" DataValueField="MOVIEID"
                                        AppendDataBoundItems="True" OnSelectedIndexChanged="ddlMovie_SelectedIndexChanged" AutoPostBack="True">
                                        <asp:ListItem Value="">-- Select Movie --</asp:ListItem>
                                    </asp:DropDownList>
                                    <asp:RequiredFieldValidator ID="rfvMovie" runat="server" ControlToValidate="ddlMovie" 
                                        ErrorMessage="Movie is required" CssClass="text-danger" Display="Dynamic" ValidationGroup="AddTicket" InitialValue="" />
                                </div>

                                <!-- Step 3: Cinema Selection -->
                                <div class="mb-3">
                                    <label for="ddlCinema" class="form-label"><strong>3. Select Cinema</strong></label>
                                    <asp:DropDownList ID="ddlCinema" runat="server" CssClass="form-select" 
                                        DataSourceID="SqlDataSourceCinemas" DataTextField="CINEMANAME" DataValueField="CINEMAID"
                                        AppendDataBoundItems="True" OnSelectedIndexChanged="ddlCinema_SelectedIndexChanged" AutoPostBack="True">
                                        <asp:ListItem Value="">-- Select Cinema --</asp:ListItem>
                                    </asp:DropDownList>
                                    <asp:RequiredFieldValidator ID="rfvCinema" runat="server" ControlToValidate="ddlCinema" 
                                        ErrorMessage="Cinema is required" CssClass="text-danger" Display="Dynamic" ValidationGroup="AddTicket" InitialValue="" />
                                </div>

                                <!-- Step 4: Hall Selection -->
                                <div class="mb-3">
                                    <label for="ddlHall" class="form-label"><strong>4. Select Hall</strong></label>
                                    <asp:DropDownList ID="ddlHall" runat="server" CssClass="form-select" 
                                        DataSourceID="SqlDataSourceHalls" DataTextField="HALLNAME" DataValueField="HALLID"
                                        AppendDataBoundItems="True" OnSelectedIndexChanged="ddlHall_SelectedIndexChanged" AutoPostBack="True">
                                        <asp:ListItem Value="">-- Select Hall --</asp:ListItem>
                                    </asp:DropDownList>
                                    <asp:RequiredFieldValidator ID="rfvHall" runat="server" ControlToValidate="ddlHall" 
                                        ErrorMessage="Hall is required" CssClass="text-danger" Display="Dynamic" ValidationGroup="AddTicket" InitialValue="" />
                                </div>

                                <!-- Step 5: Show Selection -->
                                <div class="mb-3">
                                    <label for="ddlShow" class="form-label"><strong>5. Select Show</strong></label>
                                    <asp:DropDownList ID="ddlShow" runat="server" CssClass="form-select" 
                                        DataSourceID="SqlDataSourceShows" DataTextField="SHOWINFO" DataValueField="SHOWID"
                                        AppendDataBoundItems="True" OnSelectedIndexChanged="ddlShow_SelectedIndexChanged" AutoPostBack="True">
                                        <asp:ListItem Value="">-- Select Show --</asp:ListItem>
                                    </asp:DropDownList>
                                    <asp:RequiredFieldValidator ID="rfvShow" runat="server" ControlToValidate="ddlShow" 
                                        ErrorMessage="Show is required" CssClass="text-danger" Display="Dynamic" ValidationGroup="AddTicket" InitialValue="" />
                                </div>

                                <!-- Step 6: Seat Selection -->
                                <div class="mb-3">
                                    <label for="ddlSeat" class="form-label"><strong>6. Select Seat</strong></label>
                                    <asp:DropDownList ID="ddlSeat" runat="server" CssClass="form-select" 
                                        AppendDataBoundItems="True">
                                        <asp:ListItem Value="">-- Select Seat --</asp:ListItem>
                                    </asp:DropDownList>
                                    <asp:RequiredFieldValidator ID="rfvSeat" runat="server" ControlToValidate="ddlSeat" 
                                        ErrorMessage="Seat is required" CssClass="text-danger" Display="Dynamic" ValidationGroup="AddTicket" InitialValue="" />
                                    <small class="text-muted d-block mt-1">Available seats based on hall capacity and existing bookings</small>
                                </div>

                                <!-- Step 7: Ticket Type Selection -->
                                <div class="mb-3">
                                    <label for="ddlTicketType" class="form-label"><strong>7. Ticket Type</strong></label>
                                    <asp:DropDownList ID="ddlTicketType" runat="server" CssClass="form-select" OnSelectedIndexChanged="ddlTicketType_SelectedIndexChanged" AutoPostBack="True">
                                        <asp:ListItem Value="">-- Select Type --</asp:ListItem>
                                        <asp:ListItem Value="Standard" data-price="500">Standard (Rs. 500)</asp:ListItem>
                                        <asp:ListItem Value="VIP" data-price="750">VIP (Rs. 750)</asp:ListItem>
                                        <asp:ListItem Value="Premium" data-price="1000">Premium (Rs. 1000)</asp:ListItem>
                                        <asp:ListItem Value="IMAX" data-price="1500">IMAX (Rs. 1500)</asp:ListItem>
                                    </asp:DropDownList>
                                    <asp:RequiredFieldValidator ID="rfvTicketType" runat="server" ControlToValidate="ddlTicketType" 
                                        ErrorMessage="Ticket Type is required" CssClass="text-danger" Display="Dynamic" ValidationGroup="AddTicket" InitialValue="" />
                                </div>

                                <!-- Price Display (Auto-calculated) -->
                                <div class="mb-3 p-3 bg-light rounded">
                                    <label class="form-label"><strong>Calculated Price</strong></label>
                                    <h4>Rs. <asp:Label ID="lblCalculatedPrice" runat="server" Text="0.00" ForeColor="Green"></asp:Label></h4>
                                </div>

                                <!-- Status (Default to Booked) -->
                                <asp:HiddenField ID="hdnTicketStatus" runat="server" Value="Booked" />
                                <asp:HiddenField ID="hdnTicketSubmitted" runat="server" Value="0" />

                                <asp:Label ID="lblTicketMessage" runat="server" CssClass="text-success" />
                            </ContentTemplate>
                            <Triggers>
                                <asp:AsyncPostBackTrigger ControlID="ddlMovie" EventName="SelectedIndexChanged" />
                                <asp:AsyncPostBackTrigger ControlID="ddlCinema" EventName="SelectedIndexChanged" />
                                <asp:AsyncPostBackTrigger ControlID="ddlHall" EventName="SelectedIndexChanged" />
                                <asp:AsyncPostBackTrigger ControlID="ddlShow" EventName="SelectedIndexChanged" />
                                <asp:AsyncPostBackTrigger ControlID="ddlTicketType" EventName="SelectedIndexChanged" />
                            </Triggers>
                        </asp:UpdatePanel>
                    </div>
                    <div class="modal-footer">
                        <button type="button" class="btn btn-secondary" data-bs-dismiss="modal">
                            <i class="fas fa-times"></i> Cancel
                        </button>
                        <asp:Button ID="btnAddTicket" runat="server" Text="Create Ticket" CssClass="btn btn-success" 
                            OnClick="btnAddTicket_Click" ValidationGroup="AddTicket" />
                    </div>
                </div>
            </div>
        </div>

        <!-- Hidden fields for delete operation -->
        <asp:HiddenField ID="hdnDeleteTicketId" runat="server" />
        <asp:Button ID="btnHiddenDelete" runat="server" style="display:none;" OnClick="btnHiddenDelete_Click" />

        <!-- Delete Confirmation Popup -->
        <div class="popup-overlay" id="deletePopup">
            <div class="popup-box">
                <div class="popup-icon">
                    <i class="fas fa-exclamation-triangle"></i>
                </div>
                <div class="popup-title">Delete Ticket?</div>
                <div class="popup-message">
                    Are you sure you want to delete <strong id="deleteTicketName"></strong>?
                    <br/><br/>
                    This action cannot be undone.
                </div>
                <button class="popup-btn cancel" onclick="closeDeletePopup()">
                    <i class="fas fa-times"></i> Cancel
                </button>
                <button class="popup-btn confirm-yes" onclick="proceedDelete()">
                    <i class="fas fa-trash"></i> Yes, Delete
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
        // Price calculation based on ticket type
        function calculatePrice() {
            var ticketType = document.getElementById('<%=ddlTicketType.ClientID %>').value;
            var prices = {
                'Standard': 500,
                'VIP': 750,
                'Premium': 1000,
                'IMAX': 1500
            };
            var price = prices[ticketType] || 0;
            document.getElementById('<%=lblCalculatedPrice.ClientID %>').innerText = price.toFixed(2);
        }

        function updatePriceDisplay() {
            calculatePrice();
        }

        // Re-initialize event listeners after UpdatePanel postback
        function pageLoadHandler() {
            if (document.getElementById('<%=ddlTicketType.ClientID %>')) {
                document.getElementById('<%=ddlTicketType.ClientID %>').addEventListener('change', calculatePrice);
                calculatePrice();
            }
        }

        // Call on initial page load
        if (document.readyState === 'loading') {
            document.addEventListener('DOMContentLoaded', pageLoadHandler);
        } else {
            pageLoadHandler();
        }

        // Register for UpdatePanel postbacks (ASP.NET AJAX)
        if (typeof Sys !== 'undefined' && Sys.Application) {
            Sys.Application.add_load(pageLoadHandler);
        }

        function confirmDelete(ticketId, ticketName) {
            console.log('Delete Ticket clicked for ID:', ticketId, 'Name:', ticketName);
            document.getElementById('<%=hdnDeleteTicketId.ClientID %>').value = ticketId;
            document.getElementById('deleteTicketName').innerText = ticketName;
            document.getElementById('deletePopup').classList.add('show');
        }

        function closeDeletePopup() {
            document.getElementById('deletePopup').classList.remove('show');
            document.getElementById('<%=hdnDeleteTicketId.ClientID %>').value = '';
        }

        function proceedDelete() {
            document.getElementById('deletePopup').classList.remove('show');
            __doPostBack('<%=btnHiddenDelete.UniqueID %>', '');
        }

        document.getElementById('deletePopup').addEventListener('click', function (e) {
            if (e.target === this) closeDeletePopup();
        });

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

            // Reset the button state
            ticketSubmitting = false;
            var btn = document.getElementById('<%=btnAddTicket.ClientID %>');
            if (btn) {
                btn.disabled = false;
            }
        }

        function closeResultPopup() {
            document.getElementById('resultPopup').classList.remove('show');

            // If success, close the add ticket modal after a short delay
            var popupTitle = document.getElementById('resultTitle').innerText;
            if (popupTitle === 'Ticket Created!') {
                setTimeout(function() {
                    var addTicketModal = document.getElementById('addTicketModal');
                    if (addTicketModal) {
                        var modal = bootstrap.Modal.getInstance(addTicketModal);
                        if (modal) {
                            modal.hide();
                        }
                    }
                }, 500);
            }
        }

        document.getElementById('resultPopup').addEventListener('click', function (e) {
            if (e.target === this) closeResultPopup();
        });

        // Prevent double-submit of Create Ticket button - simple approach
        var ticketSubmitting = false;

        function onCreateTicketClick() {
            if (ticketSubmitting) {
                return false;
            }
            ticketSubmitting = true;
            document.getElementById('<%=btnAddTicket.ClientID %>').disabled = true;
            return true;
        }

        // Reset flag when modal closes
        if (document.getElementById('addTicketModal')) {
            document.getElementById('addTicketModal').addEventListener('hidden.bs.modal', function () {
                ticketSubmitting = false;
                var btn = document.getElementById('<%=btnAddTicket.ClientID %>');
                if (btn) {
                    btn.disabled = false;
                }
            });
        }
    </script>
</body>
</html>
                
