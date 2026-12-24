<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Show.aspx.cs" Inherits="Kumari.Show" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Show Management - Cinema System</title>
    <meta charset="utf-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1" />
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet" />
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css" />
    <style>
        body { background-color: #f8f9fa; }
        .page-header { background: linear-gradient(135deg, #fa8bff 0%, #2bd2ff 90%, #2bff88 100%); color: white; padding: 30px 0; margin-bottom: 30px; }
        .content-card { background: white; border-radius: 10px; padding: 25px; box-shadow: 0 2px 4px rgba(0,0,0,.1); }
        .pagination-ys { padding-left: 0; margin: 20px 0; border-radius: 4px; }
        .pagination-ys table > tbody > tr > td { display: inline; }
        .pagination-ys table > tbody > tr > td > a,
        .pagination-ys table > tbody > tr > td > span {
            position: relative;
            float: left;
            padding: 8px 12px;
            line-height: 1.42857143;
            text-decoration: none;
            color: #0d6efd;
            background-color: #ffffff;
            border: 1px solid #dddddd;
            margin-left: -1px;
        }
        .pagination-ys table > tbody > tr > td > span {
            color: #fff;
            background-color: #0d6efd;
            border-color: #0d6efd;
        }

        .popup-overlay {
            display: none;
            position: fixed;
            top: 0;
            left: 0;
            width: 100%;
            height: 100%;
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
            to { transform: scale(1); opacity: 1; }
        }
        .popup-icon { font-size: 70px; margin-bottom: 20px; }
        .popup-icon.success { color: #28a745; }
        .popup-icon.error { color: #dc3545; }
        .popup-icon.warning { color: #ffc107; }
        .popup-title { font-size: 24px; font-weight: 700; margin-bottom: 10px; color: #333; }
        .popup-message { font-size: 16px; color: #666; margin-bottom: 30px; line-height: 1.5; }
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
        .popup-btn.btn-success { background: #28a745; color: white; }
        .popup-btn.btn-success:hover { background: #218838; transform: translateY(-2px); box-shadow: 0 4px 12px rgba(40,167,69,0.4); }
        .popup-btn.btn-error { background: #dc3545; color: white; }
        .popup-btn.btn-error:hover { background: #c82333; transform: translateY(-2px); box-shadow: 0 4px 12px rgba(220,53,69,0.4); }
        .popup-btn.confirm-yes { background: #dc3545; color: white; }
        .popup-btn.confirm-yes:hover { background: #c82333; transform: translateY(-2px); box-shadow: 0 4px 12px rgba(220,53,69,0.4); }
        .popup-btn.cancel { background: #6c757d; color: white; }
        .popup-btn.cancel:hover { background: #545b62; transform: translateY(-2px); box-shadow: 0 4px 12px rgba(108,117,125,0.4); }

        .table {
            table-layout: auto;
            width: 100%;
        }

        .table th,
        .table td {
            vertical-align: middle;
            white-space: nowrap;
        }

        .table tbody tr.edit-row {
            background-color: #f5f5f5 !important;
        }

        .table tbody tr.edit-row td {
            padding: 0.5rem;
            vertical-align: middle;
            white-space: nowrap;
        }

        .table .form-control,
        .table .form-select {
            width: 120px !important;
            min-width: 120px;
            max-width: 120px;
            display: inline-block;
            padding: 4px 6px;
            font-size: 12px;
            height: 34px;
        }

        .table .form-select {
            padding-right: 24px;
        }

        .table .btn-sm,
        .table td .btn {
            white-space: nowrap;
            display: inline-block;
            margin-bottom: 4px;
        }

        .table td:first-child {
            min-width: 130px;
        }

        .table td:nth-child(3) {
            min-width: 150px;
        }

        .table td:nth-child(4) {
            min-width: 140px;
        }

        .table td:nth-child(5) {
            min-width: 120px;
        }

        .table td:nth-child(6) {
            min-width: 130px;
        }

        .table td:nth-child(7),
        .table td:nth-child(8),
        .table td:nth-child(9) {
            min-width: 120px;
        }
    </style>
</head>
<body>
    <form id="form1" runat="server">
        <asp:ScriptManager ID="ScriptManager1" runat="server"></asp:ScriptManager>

        <nav class="navbar navbar-expand-lg navbar-dark bg-dark">
            <div class="container-fluid">
                <a class="navbar-brand" href="Home.aspx"><i class="fas fa-film"></i> Cinema Management</a>
                <button class="navbar-toggler" type="button" data-bs-toggle="collapse" data-bs-target="#navbarNav">
                    <span class="navbar-toggler-icon"></span>
                </button>
                <div class="collapse navbar-collapse" id="navbarNav">
                    <ul class="navbar-nav ms-auto">
                        <li class="nav-item"><a class="nav-link" href="Home.aspx"><i class="fas fa-home"></i> Home</a></li>
                        <li class="nav-item"><a class="nav-link" href="Default.aspx"><i class="fas fa-chart-line"></i> Dashboard</a></li>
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

        <div class="page-header">
            <div class="container">
                <h1><i class="fas fa-calendar-alt"></i> Show Management</h1>
                <p class="mb-0">Manage complete movie schedules</p>
            </div>
        </div>

        <asp:UpdatePanel ID="UpdatePanel1" runat="server">
            <ContentTemplate>
                <div class="container">

                    <div class="content-card">
                        <div class="d-flex justify-content-between align-items-center mb-4">
                            <h3><i class="fas fa-calendar-check"></i> Full Schedule</h3>
                            <button type="button" class="btn btn-success" data-bs-toggle="modal" data-bs-target="#addScheduleModal">
                                <i class="fas fa-plus"></i> Add Schedule
                            </button>
                        </div>

                        <asp:GridView ID="GridViewCombined" runat="server"
                            AllowPaging="True"
                            AllowSorting="True"
                            AutoGenerateColumns="False"
                            DataKeyNames="RELATIONID"
                            DataSourceID="SqlDataSourceCombined"
                            CssClass="table table-striped table-hover"
                            GridLines="None"
                            PageSize="5"
                            OnRowEditing="GridViewCombined_RowEditing"
                            OnRowUpdating="GridViewCombined_RowUpdating"
                            OnRowCancelingEdit="GridViewCombined_RowCancelingEdit"
                            OnRowDeleting="GridViewCombined_RowDeleting"
                            OnRowDataBound="GridViewCombined_RowDataBound">
                            <Columns>
                                <asp:TemplateField HeaderText="Actions">
                                    <ItemTemplate>
                                        <asp:LinkButton ID="btnEdit" runat="server" CommandName="Edit" CssClass="btn btn-sm btn-warning me-1">
                                            <i class="fas fa-edit"></i> Edit
                                        </asp:LinkButton>
                                        <button type="button" class="btn btn-sm btn-danger"
                                            onclick='confirmDeleteSchedule("<%# Eval("RELATIONID") %>", "<%# Eval("MOVIETITLE") %> at <%# Eval("CINEMANAME") %>")'>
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

                                <asp:TemplateField HeaderText="Show ID" SortExpression="SHOWID">
                                    <ItemTemplate><%# Eval("SHOWID") %></ItemTemplate>
                                    <EditItemTemplate><%# Eval("SHOWID") %></EditItemTemplate>
                                </asp:TemplateField>

                                <asp:TemplateField HeaderText="Movie" SortExpression="MOVIETITLE">
                                    <ItemTemplate><%# Eval("MOVIETITLE") %></ItemTemplate>
                                    <EditItemTemplate>
                                        <asp:DropDownList ID="ddlEditMovie" runat="server" CssClass="form-select form-select-sm"
                                            DataSourceID="SqlDataSourceMovieList" DataTextField="MOVIETITLE" DataValueField="MOVIEID">
                                        </asp:DropDownList>
                                    </EditItemTemplate>
                                </asp:TemplateField>

                                <asp:TemplateField HeaderText="Theater" SortExpression="CINEMANAME">
                                    <ItemTemplate><%# Eval("CINEMANAME") %></ItemTemplate>
                                    <EditItemTemplate>
                                        <asp:DropDownList ID="ddlEditCinema" runat="server" CssClass="form-select form-select-sm"
                                            DataSourceID="SqlDataSourceCinemaList" DataTextField="CINEMANAME" DataValueField="CINEMAID">
                                        </asp:DropDownList>
                                    </EditItemTemplate>
                                </asp:TemplateField>

                                <asp:TemplateField HeaderText="City/Location" SortExpression="CINEMALOCATION">
                                    <ItemTemplate><%# Eval("CINEMALOCATION") %></ItemTemplate>
                                    <EditItemTemplate><%# Eval("CINEMALOCATION") %></EditItemTemplate>
                                </asp:TemplateField>

                                <asp:TemplateField HeaderText="Hall" SortExpression="HALLNAME">
                                    <ItemTemplate><%# Eval("HALLNAME") %></ItemTemplate>
                                    <EditItemTemplate>
                                        <asp:DropDownList ID="ddlEditHall" runat="server" CssClass="form-select form-select-sm"
                                            DataSourceID="SqlDataSourceHallList" DataTextField="HALLNAME" DataValueField="HALLID">
                                        </asp:DropDownList>
                                    </EditItemTemplate>
                                </asp:TemplateField>

                                <asp:TemplateField HeaderText="Show Date" SortExpression="SHOWDATE">
                                    <ItemTemplate><%# Eval("SHOWDATE", "{0:MM/dd/yyyy}") %></ItemTemplate>
                                    <EditItemTemplate>
                                        <asp:TextBox ID="txtEditShowDate" runat="server" Text='<%# Eval("SHOWDATE", "{0:MM/dd/yyyy}") %>' CssClass="form-control form-control-sm"></asp:TextBox>
                                    </EditItemTemplate>
                                </asp:TemplateField>

                                <asp:TemplateField HeaderText="Start Time" SortExpression="STARTTIME">
                                    <ItemTemplate><%# Eval("STARTTIME") %></ItemTemplate>
                                    <EditItemTemplate>
                                        <asp:TextBox ID="txtEditStartTime" runat="server" Text='<%# Eval("STARTTIME") %>' CssClass="form-control form-control-sm"></asp:TextBox>
                                    </EditItemTemplate>
                                </asp:TemplateField>

                                <asp:TemplateField HeaderText="End Time" SortExpression="ENDTIME">
                                    <ItemTemplate><%# Eval("ENDTIME") %></ItemTemplate>
                                    <EditItemTemplate>
                                        <asp:TextBox ID="txtEditEndTime" runat="server" Text='<%# Eval("ENDTIME") %>' CssClass="form-control form-control-sm"></asp:TextBox>
                                    </EditItemTemplate>
                                </asp:TemplateField>
                            </Columns>
                            <PagerStyle CssClass="pagination-ys" HorizontalAlign="Center" />
                            <HeaderStyle CssClass="table-success" />
                            <EmptyDataTemplate>
                                <div class="alert alert-info text-center" role="alert">
                                    <i class="fas fa-info-circle fa-3x mb-3"></i>
                                    <h5>No Schedule Data Found</h5>
                                    <p>Start by adding entries using the button above.</p>
                                </div>
                            </EmptyDataTemplate>
                        </asp:GridView>
                    </div>

                </div>
            </ContentTemplate>
        </asp:UpdatePanel>

        <asp:SqlDataSource ID="SqlDataSourceCombined" runat="server"
            ConnectionString="<%$ ConnectionStrings:ConnectionString %>"
            ProviderName="<%$ ConnectionStrings:ConnectionString.ProviderName %>"
            SelectCommand="
                SELECT
                    X.RELATIONID,
                    X.SHOWID,
                    X.MOVIETITLE,
                    X.CINEMANAME,
                    X.CINEMALOCATION,
                    X.HALLNAME,
                    X.SHOWDATE,
                    X.STARTTIME,
                    X.ENDTIME,
                    X.MOVIEID,
                    X.CINEMAID,
                    X.HALLID
                FROM
                (
                    SELECT
                        SMCH.ROWID AS RELATIONID,
                        S.SHOWID,
                        M.MOVIETITLE,
                        C.CINEMANAME,
                        C.CINEMALOCATION,
                        H.HALLNAME,
                        S.SHOWDATE,
                        S.STARTTIME,
                        S.ENDTIME,
                        SMCH.MOVIEID,
                        SMCH.CINEMAID,
                        SMCH.HALLID,
                        ROW_NUMBER() OVER (PARTITION BY S.SHOWID ORDER BY SMCH.ROWID) AS RN
                    FROM SHOW S
                    INNER JOIN SHOW_MOVIE_CINEMA_HALL SMCH ON S.SHOWID = SMCH.SHOWID
                    INNER JOIN MOVIE M ON SMCH.MOVIEID = M.MOVIEID
                    INNER JOIN CINEMA C ON SMCH.CINEMAID = C.CINEMAID
                    INNER JOIN HALL H ON SMCH.HALLID = H.HALLID
                ) X
                WHERE X.RN = 1
                ORDER BY X.SHOWID ASC">
        </asp:SqlDataSource>

        <asp:SqlDataSource ID="SqlDataSourceMovieList" runat="server"
            ConnectionString="<%$ ConnectionStrings:ConnectionString %>"
            ProviderName="<%$ ConnectionStrings:ConnectionString.ProviderName %>"
            SelectCommand="SELECT MOVIEID, MOVIETITLE FROM MOVIE ORDER BY MOVIETITLE">
        </asp:SqlDataSource>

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

        <div class="modal fade" id="addScheduleModal" tabindex="-1" aria-hidden="true">
            <div class="modal-dialog">
                <div class="modal-content">
                    <div class="modal-header bg-success text-white">
                        <h5 class="modal-title"><i class="fas fa-plus"></i> Add Schedule Entry</h5>
                        <button type="button" class="btn-close btn-close-white" data-bs-dismiss="modal"></button>
                    </div>
                    <div class="modal-body">
                        <div class="mb-3">
                            <label class="form-label">Show Date</label>
                            <asp:TextBox ID="txtScheduleShowDate" runat="server" CssClass="form-control" placeholder="MM/DD/YYYY e.g. 09/03/2026" />
                        </div>
                        <div class="mb-3">
                            <label class="form-label">Start Time</label>
                            <asp:TextBox ID="txtScheduleStartTime" runat="server" CssClass="form-control" placeholder="10:00 AM" />
                        </div>
                        <div class="mb-3">
                            <label class="form-label">End Time</label>
                            <asp:TextBox ID="txtScheduleEndTime" runat="server" CssClass="form-control" placeholder="01:30 PM" />
                        </div>
                        <div class="mb-3">
                            <label class="form-label">Select Movie</label>
                            <asp:DropDownList ID="ddlMovie" runat="server" CssClass="form-select"
                                DataSourceID="SqlDataSourceMovieList" DataTextField="MOVIETITLE" DataValueField="MOVIEID">
                            </asp:DropDownList>
                        </div>
                        <div class="mb-3">
                            <label class="form-label">Select Cinema</label>
                            <asp:DropDownList ID="ddlCinema" runat="server" CssClass="form-select"
                                DataSourceID="SqlDataSourceCinemaList" DataTextField="CINEMANAME" DataValueField="CINEMAID">
                            </asp:DropDownList>
                        </div>
                        <div class="mb-3">
                            <label class="form-label">Select Hall</label>
                            <asp:DropDownList ID="ddlHall" runat="server" CssClass="form-select"
                                DataSourceID="SqlDataSourceHallList" DataTextField="HALLNAME" DataValueField="HALLID">
                            </asp:DropDownList>
                        </div>
                        <asp:Label ID="lblScheduleMessage" runat="server" CssClass="text-success" />
                    </div>
                    <div class="modal-footer">
                        <button type="button" class="btn btn-secondary" data-bs-dismiss="modal">Cancel</button>
                        <asp:Button ID="btnAddSchedule" runat="server"
                            Text="Add Schedule"
                            CssClass="btn btn-success"
                            OnClick="btnAddSchedule_Click"
                            UseSubmitBehavior="false"
                            OnClientClick="this.disabled=true; this.value='Saving...';" />
                    </div>
                </div>
            </div>
        </div>

        <asp:HiddenField ID="hdnDeleteScheduleId" runat="server" />
        <asp:Button ID="btnHiddenDeleteSchedule" runat="server" style="display:none;" OnClick="btnHiddenDeleteSchedule_Click" />

        <div class="popup-overlay" id="deleteSchedulePopup">
            <div class="popup-box">
                <div class="popup-icon">
                    <i class="fas fa-exclamation-triangle"></i>
                </div>
                <div class="popup-title">Delete Schedule Entry?</div>
                <div class="popup-message">
                    Are you sure you want to delete schedule for <strong id="deleteScheduleName"></strong>?
                    <br /><br />
                    This will permanently remove the show date, time, and linked schedule details. This action cannot be undone.
                </div>
                <button class="popup-btn cancel" onclick="closeDeleteSchedulePopup()">
                    <i class="fas fa-times"></i> Cancel
                </button>
                <button class="popup-btn confirm-yes" onclick="proceedDeleteSchedule()">
                    <i class="fas fa-trash"></i> Yes, Delete
                </button>
            </div>
        </div>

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
        function confirmDeleteSchedule(scheduleId, scheduleName) {
            document.getElementById('<%=hdnDeleteScheduleId.ClientID %>').value = scheduleId;
            document.getElementById('deleteScheduleName').innerText = scheduleName;
            document.getElementById('deleteSchedulePopup').classList.add('show');
        }

        function closeDeleteSchedulePopup() {
            document.getElementById('deleteSchedulePopup').classList.remove('show');
            document.getElementById('<%=hdnDeleteScheduleId.ClientID %>').value = '';
        }

        function proceedDeleteSchedule() {
            document.getElementById('deleteSchedulePopup').classList.remove('show');
            __doPostBack('<%=btnHiddenDeleteSchedule.UniqueID %>', '');
        }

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

        document.getElementById('deleteSchedulePopup').addEventListener('click', function (e) {
            if (e.target === this) closeDeleteSchedulePopup();
        });

        document.getElementById('resultPopup').addEventListener('click', function (e) {
            if (e.target === this) closeResultPopup();
        });
    </script>
</body>
</html>