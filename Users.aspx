<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Users.aspx.cs" Inherits="Kumari.Users" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>User Management - Cinema System</title>
    <meta charset="utf-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1" />

    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet" />
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css" />

    <style>
        body {
            background-color: #f8f9fa;
        }
        .page-header {
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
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

        /* DELETE POPUP STYLES */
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
                <h1><i class="fas fa-users-cog"></i> User Management</h1>
                <p class="mb-0">Manage all cinema system users</p>
            </div>
        </div>

        <!-- Main Content -->
        <div class="container">
            <div class="content-card">
                <div class="d-flex justify-content-between align-items-center mb-4">
                    <h3><i class="fas fa-list"></i> All Users</h3>
                    <div>
                       <!-- <a href="Default.aspx" class="btn btn-outline-primary me-2">
                            <i class="fas fa-arrow-left"></i> Back to Dashboard
                        </a> -->
                        <button type="button" class="btn btn-success" data-bs-toggle="modal" data-bs-target="#addUserModal">
                            <i class="fas fa-plus"></i> Add New User
                        </button>
                    </div>
                </div>

                <asp:GridView ID="GridView1" runat="server" 
                    AllowPaging="True" 
                    AllowSorting="True" 
                    AutoGenerateColumns="False" 
                    DataKeyNames="USERID" 
                    DataSourceID="SqlDataSource1"
                    CssClass="table table-striped table-hover"
                    GridLines="None"
                    PageSize="15"
                    OnRowUpdated="GridView1_RowUpdated">
                    <Columns>
                        <asp:TemplateField HeaderText="Actions">
                            <ItemTemplate>
                                <asp:LinkButton ID="btnEdit" runat="server" CommandName="Edit" CssClass="btn btn-sm btn-warning me-1">
                                    <i class="fas fa-edit"></i> Edit
                                </asp:LinkButton>
                                <button type="button" class="btn btn-sm btn-danger" 
                                    onclick='confirmDelete("<%# Eval("USERID") %>", "<%# Eval("USERNAME") %>")'>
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

                        <asp:BoundField DataField="USERID" HeaderText="User ID" ReadOnly="True" SortExpression="USERID" />
                        <asp:BoundField DataField="USERNAME" HeaderText="Name" SortExpression="USERNAME" />
                        <asp:BoundField DataField="USERPHONE" HeaderText="Phone" SortExpression="USERPHONE" />
                        <asp:BoundField DataField="USEREMAIL" HeaderText="Email" SortExpression="USEREMAIL" />
                        <asp:BoundField DataField="USERADDRESS" HeaderText="Address" SortExpression="USERADDRESS" />
                    </Columns>
                    <PagerStyle CssClass="pagination-ys" HorizontalAlign="Center" />
                    <HeaderStyle CssClass="table-primary" />
                </asp:GridView>
            </div>
        </div>
        <asp:SqlDataSource ID="SqlDataSource1" runat="server" 
            ConnectionString="<%$ ConnectionStrings:ConnectionString %>" 
            DeleteCommand="BEGIN 
                BEGIN DELETE FROM Movie_Table WHERE userId = :USERID; EXCEPTION WHEN OTHERS THEN NULL; END;
                BEGIN DELETE FROM Cinema_Table WHERE userId = :USERID; EXCEPTION WHEN OTHERS THEN NULL; END;
                BEGIN DELETE FROM Hall_Table WHERE userId = :USERID; EXCEPTION WHEN OTHERS THEN NULL; END;
                BEGIN DELETE FROM Show_Table WHERE userId = :USERID; EXCEPTION WHEN OTHERS THEN NULL; END;
                BEGIN DELETE FROM User_Ticket WHERE userId = :USERID; EXCEPTION WHEN OTHERS THEN NULL; END;
                BEGIN DELETE FROM Ticket_Table WHERE userId = :USERID; EXCEPTION WHEN OTHERS THEN NULL; END;
                DELETE FROM Users WHERE userId = :USERID;
            END;" 
            InsertCommand="INSERT INTO &quot;USERS&quot; (&quot;USERID&quot;, &quot;USERNAME&quot;, &quot;USERPHONE&quot;, &quot;USEREMAIL&quot;, &quot;USERADDRESS&quot;) VALUES (:USERID, :USERNAME, :USERPHONE, :USEREMAIL, :USERADDRESS)" 
            ProviderName="<%$ ConnectionStrings:ConnectionString.ProviderName %>" 
            SelectCommand="SELECT &quot;USERID&quot;, &quot;USERNAME&quot;, &quot;USERPHONE&quot;, &quot;USEREMAIL&quot;, &quot;USERADDRESS&quot; FROM &quot;USERS&quot; ORDER BY &quot;USERID&quot;" 
            UpdateCommand="UPDATE &quot;USERS&quot; SET &quot;USERNAME&quot; = :USERNAME, &quot;USERPHONE&quot; = :USERPHONE, &quot;USEREMAIL&quot; = :USEREMAIL, &quot;USERADDRESS&quot; = :USERADDRESS WHERE &quot;USERID&quot; = :USERID">
            <DeleteParameters> <!--This passes USERID value to SQL query-->
                <asp:Parameter Name="USERID" Type="Decimal" />
            </DeleteParameters>
            <InsertParameters> <!--These take input values from form and send to DB-->
                <asp:Parameter Name="USERID" Type="Decimal" />
                <asp:Parameter Name="USERNAME" Type="String" />
                <asp:Parameter Name="USERPHONE" Type="String" />
                <asp:Parameter Name="USEREMAIL" Type="String" />
                <asp:Parameter Name="USERADDRESS" Type="String" />
            </InsertParameters>
            <UpdateParameters> <!--used for updating existing data-->
                <asp:Parameter Name="USERNAME" Type="String" />
                <asp:Parameter Name="USERPHONE" Type="String" />
                <asp:Parameter Name="USEREMAIL" Type="String" />
                <asp:Parameter Name="USERADDRESS" Type="String" />
                <asp:Parameter Name="USERID" Type="Decimal" />
            </UpdateParameters>
        </asp:SqlDataSource>

        <!-- Hidden fields for delete operation -->
        <asp:HiddenField ID="hdnDeleteUserId" runat="server" />
        <asp:Button ID="btnHiddenDelete" runat="server" style="display:none;" OnClick="btnHiddenDelete_Click" />

        <!-- Delete Confirmation Popup -->
        <div class="popup-overlay" id="deletePopup">
            <div class="popup-box">
                <div class="popup-icon">
                    <i class="fas fa-exclamation-triangle"></i>
                </div>
                <div class="popup-title">Delete User?</div>
                <div class="popup-message">
                    Are you sure you want to delete user <strong id="deleteUserName"></strong>?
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

        <!-- Add User Modal -->
        <div class="modal fade" id="addUserModal" tabindex="-1" aria-labelledby="addUserModalLabel" aria-hidden="true">
            <div class="modal-dialog">
                <div class="modal-content">
                    <div class="modal-header bg-primary text-white">
                        <h5 class="modal-title" id="addUserModalLabel">
                            <i class="fas fa-user-plus"></i> Add New User
                        </h5>
                        <button type="button" class="btn-close btn-close-white" data-bs-dismiss="modal" aria-label="Close"></button>
                    </div>
                    <div class="modal-body">
                        <div class="mb-3">
                            <label for="txtUserId" class="form-label">User ID</label>
                            <asp:TextBox ID="txtUserId" runat="server" CssClass="form-control" placeholder="Enter User ID" />
                            <asp:RequiredFieldValidator ID="rfvUserId" runat="server" ControlToValidate="txtUserId" 
                                ErrorMessage="User ID is required" CssClass="text-danger" Display="Dynamic" ValidationGroup="AddUser" />
                            <asp:RegularExpressionValidator ID="revUserId" runat="server" ControlToValidate="txtUserId"
                                ErrorMessage="User ID must be numeric only" CssClass="text-danger" Display="Dynamic" 
                                ValidationExpression="^\d+$" ValidationGroup="AddUser" />
                        </div>
                        <div class="mb-3">
                            <label for="txtUserName" class="form-label">Name</label>
                            <asp:TextBox ID="txtUserName" runat="server" CssClass="form-control" placeholder="Enter Full Name" />
                            <asp:RequiredFieldValidator ID="rfvUserName" runat="server" ControlToValidate="txtUserName" 
                                ErrorMessage="Name is required" CssClass="text-danger" Display="Dynamic" ValidationGroup="AddUser" />
                            <asp:RegularExpressionValidator ID="revUserName" runat="server" ControlToValidate="txtUserName"
                                ErrorMessage="Name must contain only letters and spaces" CssClass="text-danger" Display="Dynamic" 
                                ValidationExpression="^[a-zA-Z\s]+$" ValidationGroup="AddUser" />
                        </div>
                        <div class="mb-3">
                            <label for="txtUserPhone" class="form-label">Phone</label>
                            <asp:TextBox ID="txtUserPhone" runat="server" CssClass="form-control" placeholder="Enter 10-digit Phone Number" MaxLength="10" />
                            <asp:RequiredFieldValidator ID="rfvUserPhone" runat="server" ControlToValidate="txtUserPhone" 
                                ErrorMessage="Phone is required" CssClass="text-danger" Display="Dynamic" ValidationGroup="AddUser" />
                            <asp:RegularExpressionValidator ID="revUserPhone" runat="server" ControlToValidate="txtUserPhone"
                                ErrorMessage="Phone must be exactly 10 digits (e.g., 9812345678)" CssClass="text-danger" Display="Dynamic" 
                                ValidationExpression="^[0-9]{10}$" ValidationGroup="AddUser" />
                        </div>
                        <div class="mb-3">
                            <label for="txtUserEmail" class="form-label">Email</label>
                            <asp:TextBox ID="txtUserEmail" runat="server" CssClass="form-control" TextMode="Email" placeholder="Enter Email" />
                            <asp:RequiredFieldValidator ID="rfvUserEmail" runat="server" ControlToValidate="txtUserEmail" 
                                ErrorMessage="Email is required" CssClass="text-danger" Display="Dynamic" ValidationGroup="AddUser" />
                            <asp:RegularExpressionValidator ID="revUserEmail" runat="server" ControlToValidate="txtUserEmail"
                                ErrorMessage="Invalid email format (e.g., user@example.com)" CssClass="text-danger" Display="Dynamic" 
                                ValidationExpression="^\w+([-+.']\w+)*@\w+([-.]\w+)*\.\w+([-.]\w+)*$" ValidationGroup="AddUser" />
                        </div>
                        <div class="mb-3">
                            <label for="txtUserAddress" class="form-label">Address</label>
                            <asp:TextBox ID="txtUserAddress" runat="server" CssClass="form-control" TextMode="MultiLine" Rows="2" placeholder="Enter Address" />
                            <asp:RequiredFieldValidator ID="rfvUserAddress" runat="server" ControlToValidate="txtUserAddress" 
                                ErrorMessage="Address is required" CssClass="text-danger" Display="Dynamic" ValidationGroup="AddUser" />
                        </div>
                        <asp:Label ID="lblMessage" runat="server" CssClass="text-success" />
                    </div>
                    <div class="modal-footer">
                        <button type="button" class="btn btn-secondary" data-bs-dismiss="modal">
                            <i class="fas fa-times"></i> Cancel
                        </button>
                        <asp:Button ID="btnAddUser" runat="server" Text="Add User" CssClass="btn btn-primary" 
                            OnClick="btnAddUser_Click" ValidationGroup="AddUser" />
                    </div>
                </div>
            </div>
        </div>

    </form>

    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
    <script>
        // Show delete confirmation popup
        function confirmDelete(userId, userName) {
            console.log('Delete clicked for User ID:', userId, 'Name:', userName);
            document.getElementById('<%=hdnDeleteUserId.ClientID %>').value = userId;
            document.getElementById('deleteUserName').innerText = userName;
            document.getElementById('deletePopup').classList.add('show');
        }

        // Close delete popup
        function closeDeletePopup() {
            document.getElementById('deletePopup').classList.remove('show');
            document.getElementById('<%=hdnDeleteUserId.ClientID %>').value = '';
        }

        // Proceed with delete
        function proceedDelete() {
            var userId = document.getElementById('<%=hdnDeleteUserId.ClientID %>').value;
            console.log('Proceeding with delete for User ID:', userId);

            document.getElementById('deletePopup').classList.remove('show');

            // Use __doPostBack to ensure proper postback
            __doPostBack('<%=btnHiddenDelete.UniqueID %>', '');
        }

        // Close popup when clicking outside
        document.getElementById('deletePopup').addEventListener('click', function (e) {
            if (e.target === this) closeDeletePopup();
        });

        // SUCCESS/ERROR RESULT POPUP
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