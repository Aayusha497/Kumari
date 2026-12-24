<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Movie.aspx.cs" Inherits="Kumari.Movie" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Movie Management - Cinema System</title>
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
            background: linear-gradient(135deg, #f093fb 0%, #f5576c 100%);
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
                <h1><i class="fas fa-film"></i> Movie Management</h1>
                <p class="mb-0">Manage all movies in the system</p>
            </div>
        </div>

        <!-- Main Content -->
        <div class="container">
            <div class="content-card">
                <div class="d-flex justify-content-between align-items-center mb-4">
                    <h3><i class="fas fa-list"></i> All Movies</h3>
                    <div>
                       <!-- <a href="Default.aspx" class="btn btn-outline-primary me-2">
                            <i class="fas fa-arrow-left"></i> Back to Dashboard
                        </a> -->
                        <button type="button" class="btn btn-success" data-bs-toggle="modal" data-bs-target="#addMovieModal">
                            <i class="fas fa-plus"></i> Add New Movie
                        </button>
                    </div>
                </div>

                <asp:GridView ID="GridView1" runat="server" 
                    AllowPaging="True" 
                    AllowSorting="True" 
                    AutoGenerateColumns="False" 
                    DataKeyNames="MOVIEID" 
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
                                <button type="button" class="btn btn-sm btn-danger" 
                                    onclick='confirmDelete("<%# Eval("MOVIEID") %>", "<%# Eval("MOVIETITLE") %>")'>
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

                        <asp:BoundField DataField="MOVIEID" HeaderText="Movie ID" ReadOnly="True" SortExpression="MOVIEID" />
                        <asp:BoundField DataField="MOVIETITLE" HeaderText="Title" SortExpression="MOVIETITLE" />
                        <asp:BoundField DataField="MOVIEDURATION" HeaderText="Duration (min)" SortExpression="MOVIEDURATION" />
                        <asp:BoundField DataField="RELEASEDATE" HeaderText="Release Date" SortExpression="RELEASEDATE" DataFormatString="{0:MM/dd/yyyy}" />
                        <asp:BoundField DataField="MOVIEGENRE" HeaderText="Genre" SortExpression="MOVIEGENRE" />
                    </Columns>
                    <PagerStyle CssClass="pagination-ys" HorizontalAlign="Center" />
                    <HeaderStyle CssClass="table-success" />
                </asp:GridView>
            </div>
        </div>

        <asp:SqlDataSource ID="SqlDataSource1" runat="server" 
            ConnectionString="<%$ ConnectionStrings:ConnectionString %>" 
            InsertCommand="INSERT INTO &quot;MOVIE&quot; (&quot;MOVIEID&quot;, &quot;MOVIETITLE&quot;, &quot;MOVIEDURATION&quot;, &quot;RELEASEDATE&quot;, &quot;MOVIEGENRE&quot;) VALUES (:MOVIEID, :MOVIETITLE, :MOVIEDURATION, :RELEASEDATE, :MOVIEGENRE)" 
            ProviderName="<%$ ConnectionStrings:ConnectionString.ProviderName %>" 
            SelectCommand="SELECT &quot;MOVIEID&quot;, &quot;MOVIETITLE&quot;, &quot;MOVIEDURATION&quot;, &quot;RELEASEDATE&quot;, &quot;MOVIEGENRE&quot; FROM &quot;MOVIE&quot; ORDER BY &quot;MOVIEID&quot;" 
            UpdateCommand="UPDATE &quot;MOVIE&quot; SET &quot;MOVIETITLE&quot; = :MOVIETITLE, &quot;MOVIEDURATION&quot; = :MOVIEDURATION, &quot;RELEASEDATE&quot; = :RELEASEDATE, &quot;MOVIEGENRE&quot; = :MOVIEGENRE WHERE &quot;MOVIEID&quot; = :MOVIEID">
            <InsertParameters>
                <asp:Parameter Name="MOVIEID" Type="Decimal" />
                <asp:Parameter Name="MOVIETITLE" Type="String" />
                <asp:Parameter Name="MOVIEDURATION" Type="String" />
                <asp:Parameter Name="RELEASEDATE" Type="DateTime" />
                <asp:Parameter Name="MOVIEGENRE" Type="String" />
            </InsertParameters>
            <UpdateParameters>
                <asp:Parameter Name="MOVIETITLE" Type="String" />
                <asp:Parameter Name="MOVIEDURATION" Type="String" />
                <asp:Parameter Name="RELEASEDATE" Type="DateTime" />
                <asp:Parameter Name="MOVIEGENRE" Type="String" />
                <asp:Parameter Name="MOVIEID" Type="Decimal" />
            </UpdateParameters>
        </asp:SqlDataSource>

        <!-- Hidden fields for delete operation -->
        <asp:HiddenField ID="hdnDeleteMovieId" runat="server" />
        <asp:Button ID="btnHiddenDelete" runat="server" style="display:none;" OnClick="btnHiddenDelete_Click" />

        <!-- Delete Confirmation Popup -->
        <div class="popup-overlay" id="deletePopup">
            <div class="popup-box">
                <div class="popup-icon">
                    <i class="fas fa-exclamation-triangle"></i>
                </div>
                <div class="popup-title">Delete Movie?</div>
                <div class="popup-message">
                    Are you sure you want to delete movie <strong id="deleteMovieName"></strong>?
                    <br/><br/>
                    This will permanently remove all associated records. This action cannot be undone.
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

        <!-- Add Movie Modal -->
        <div class="modal fade" id="addMovieModal" tabindex="-1" aria-labelledby="addMovieModalLabel" aria-hidden="true">
            <div class="modal-dialog">
                <div class="modal-content">
                    <div class="modal-header bg-success text-white">
                        <h5 class="modal-title" id="addMovieModalLabel">
                            <i class="fas fa-film"></i> Add New Movie
                        </h5>
                        <button type="button" class="btn-close btn-close-white" data-bs-dismiss="modal" aria-label="Close"></button>
                    </div>
                    <div class="modal-body">
                        <div class="mb-3">
                            <label for="txtMovieId" class="form-label">Movie ID</label>
                            <asp:TextBox ID="txtMovieId" runat="server" CssClass="form-control" placeholder="Enter Movie ID" />
                            <asp:RequiredFieldValidator ID="rfvMovieId" runat="server" ControlToValidate="txtMovieId" 
                                ErrorMessage="Movie ID is required" CssClass="text-danger" Display="Dynamic" ValidationGroup="AddMovie" />
                            <asp:RegularExpressionValidator ID="revMovieId" runat="server" ControlToValidate="txtMovieId"
                                ErrorMessage="Movie ID must be numeric only" CssClass="text-danger" Display="Dynamic" 
                                ValidationExpression="^\d+$" ValidationGroup="AddMovie" />
                        </div>
                        <div class="mb-3">
                            <label for="txtMovieTitle" class="form-label">Movie Title</label>
                            <asp:TextBox ID="txtMovieTitle" runat="server" CssClass="form-control" placeholder="Enter Movie Title" />
                            <asp:RequiredFieldValidator ID="rfvMovieTitle" runat="server" ControlToValidate="txtMovieTitle" 
                                ErrorMessage="Title is required" CssClass="text-danger" Display="Dynamic" ValidationGroup="AddMovie" />
                        </div>
                        <div class="mb-3">
                            <label for="txtMovieDuration" class="form-label">Duration (minutes)</label>
                            <asp:TextBox ID="txtMovieDuration" runat="server" CssClass="form-control" placeholder="e.g., 120" />
                            <asp:RequiredFieldValidator ID="rfvMovieDuration" runat="server" ControlToValidate="txtMovieDuration" 
                                ErrorMessage="Duration is required" CssClass="text-danger" Display="Dynamic" ValidationGroup="AddMovie" />
                            <asp:RegularExpressionValidator ID="revMovieDuration" runat="server" ControlToValidate="txtMovieDuration"
                                ErrorMessage="Duration must be numeric (30-300 minutes)" CssClass="text-danger" Display="Dynamic" 
                                ValidationExpression="^\d+$" ValidationGroup="AddMovie" />
                            <asp:RangeValidator ID="rvMovieDuration" runat="server" ControlToValidate="txtMovieDuration"
                                ErrorMessage="Duration must be between 30 and 300 minutes" CssClass="text-danger" Display="Dynamic" 
                                MinimumValue="30" MaximumValue="300" Type="Integer" ValidationGroup="AddMovie" />
                        </div>
                        <div class="mb-3">
                            <label for="txtReleaseDate" class="form-label">Release Date</label>
                            <asp:TextBox ID="txtReleaseDate" runat="server" CssClass="form-control" TextMode="Date" />
                            <asp:RequiredFieldValidator ID="rfvReleaseDate" runat="server" ControlToValidate="txtReleaseDate" 
                                ErrorMessage="Release date is required" CssClass="text-danger" Display="Dynamic" ValidationGroup="AddMovie" />
                        </div>
                        <div class="mb-3">
                            <label for="ddlMovieGenre" class="form-label">Genre</label>
                            <asp:DropDownList ID="ddlMovieGenre" runat="server" CssClass="form-select">
                                <asp:ListItem Value="">-- Select Genre --</asp:ListItem>
                                <asp:ListItem Value="Action">Action</asp:ListItem>
                                <asp:ListItem Value="Comedy">Comedy</asp:ListItem>
                                <asp:ListItem Value="Drama">Drama</asp:ListItem>
                                <asp:ListItem Value="Horror">Horror</asp:ListItem>
                                <asp:ListItem Value="Romance">Romance</asp:ListItem>
                                <asp:ListItem Value="Sci-Fi">Sci-Fi</asp:ListItem>
                                <asp:ListItem Value="Thriller">Thriller</asp:ListItem>
                            </asp:DropDownList>
                            <asp:RequiredFieldValidator ID="rfvMovieGenre" runat="server" ControlToValidate="ddlMovieGenre" 
                                ErrorMessage="Genre is required" CssClass="text-danger" Display="Dynamic" ValidationGroup="AddMovie" InitialValue="" />
                        </div>
                        <asp:Label ID="lblMovieMessage" runat="server" CssClass="text-success" />
                    </div>
                    <div class="modal-footer">
                        <button type="button" class="btn btn-secondary" data-bs-dismiss="modal">
                            <i class="fas fa-times"></i> Cancel
                        </button>
                        <asp:Button ID="btnAddMovie" runat="server" Text="Add Movie" CssClass="btn btn-success" 
                            OnClick="btnAddMovie_Click" ValidationGroup="AddMovie" />
                    </div>
                </div>
            </div>
        </div>

    </form>

    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
    <script>
        // Show delete confirmation popup
        function confirmDelete(movieId, movieTitle) {
            console.log('Delete clicked for Movie ID:', movieId, 'Title:', movieTitle);
            document.getElementById('<%=hdnDeleteMovieId.ClientID %>').value = movieId;
            document.getElementById('deleteMovieName').innerText = movieTitle;
            document.getElementById('deletePopup').classList.add('show');
        }

        // Close delete popup
        function closeDeletePopup() {
            document.getElementById('deletePopup').classList.remove('show');
            document.getElementById('<%=hdnDeleteMovieId.ClientID %>').value = '';
        }

        // Proceed with delete
        function proceedDelete() {
            var movieId = document.getElementById('<%=hdnDeleteMovieId.ClientID %>').value;
            console.log('Proceeding with delete for Movie ID:', movieId);

            document.getElementById('deletePopup').classList.remove('show');

            // Use __doPostBack to ensure proper postback
            __doPostBack('<%=btnHiddenDelete.UniqueID %>', '');
        }

        // Close popup when clicking outside
        document.getElementById('deletePopup').addEventListener('click', function (e) {
            if (e.target === this) closeDeletePopup();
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

        // Close result popup when clicking outside
        document.getElementById('resultPopup').addEventListener('click', function (e) {
            if (e.target === this) closeResultPopup();
        });
    </script>
</body>
</html>
