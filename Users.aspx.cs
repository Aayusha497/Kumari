using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data;

namespace Kumari
{
    public partial class Users : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            // Check if there's a popup to show from session
            if (Session["PopupType"] != null)
            {
                string type = Session["PopupType"].ToString();
                string title = Session["PopupTitle"].ToString();
                string message = Session["PopupMessage"].ToString();

                // Clear session
                Session.Remove("PopupType");
                Session.Remove("PopupTitle");
                Session.Remove("PopupMessage");

                // Show popup
                ScriptManager.RegisterStartupScript(this, GetType(), "sessionPopup",
                    $"showResultPopup('{type}', '{title}', '{message}');", true);
            }
        }

        protected void FormView1_PageIndexChanging(object sender, FormViewPageEventArgs e)
        {

        }

        protected void btnAddUser_Click(object sender, EventArgs e)
        {
            try
            {
                // First, check if User ID already exists
                string userIdToCheck = txtUserId.Text.Trim();

                if (CheckUserIdExists(userIdToCheck))
                {
                    // User ID already exists - show error popup
                    Session["PopupType"] = "error";
                    Session["PopupTitle"] = "Duplicate User ID";
                    Session["PopupMessage"] = $"User ID '{userIdToCheck}' already exists. Please use a different User ID.";
                    Response.Redirect(Request.RawUrl);
                    return;
                }

                SqlDataSource1.InsertParameters["USERID"].DefaultValue = txtUserId.Text;
                SqlDataSource1.InsertParameters["USERNAME"].DefaultValue = txtUserName.Text;
                SqlDataSource1.InsertParameters["USERPHONE"].DefaultValue = txtUserPhone.Text;
                SqlDataSource1.InsertParameters["USEREMAIL"].DefaultValue = txtUserEmail.Text;
                SqlDataSource1.InsertParameters["USERADDRESS"].DefaultValue = txtUserAddress.Text;

                SqlDataSource1.Insert();

                // Clear form fields
                txtUserId.Text = "";
                txtUserName.Text = "";
                txtUserPhone.Text = "";
                txtUserEmail.Text = "";
                txtUserAddress.Text = "";

                // Set success popup in session
                Session["PopupType"] = "success";
                Session["PopupTitle"] = "User Added!";
                Session["PopupMessage"] = "New user has been successfully added to the system.";

                Response.Redirect(Request.RawUrl);
            }
            catch (Exception ex)
            {
                Session["PopupType"] = "error";
                Session["PopupTitle"] = "Add Failed";
                Session["PopupMessage"] = $"Unable to add user: {ex.Message}";
                Response.Redirect(Request.RawUrl);
            }
        }

        // Method to check if User ID already exists
        private bool CheckUserIdExists(string userId)
        {
            using (var conn = new System.Data.OracleClient.OracleConnection(
                System.Configuration.ConfigurationManager.ConnectionStrings["ConnectionString"].ConnectionString))
            {
                conn.Open();
                using (var cmd = new System.Data.OracleClient.OracleCommand(
                    "SELECT COUNT(*) FROM \"USERS\" WHERE \"USERID\" = :USERID", conn))
                {
                    cmd.Parameters.Add("USERID", System.Data.OracleClient.OracleType.Number).Value = decimal.Parse(userId);
                    int count = Convert.ToInt32(cmd.ExecuteScalar());
                    return count > 0;
                }
            }
        }

        protected void GridView1_RowUpdated(object sender, GridViewUpdatedEventArgs e)
        {
            if (e.Exception != null)
            {
                e.ExceptionHandled = true;
                Session["PopupType"] = "error";
                Session["PopupTitle"] = "Update Failed";
                Session["PopupMessage"] = "Unable to update user information. Please verify all fields are correctly filled.";
            }
            else
            {
                Session["PopupType"] = "success";
                Session["PopupTitle"] = "User Updated!";
                Session["PopupMessage"] = "User details have been updated successfully.";
            }
            Response.Redirect(Request.RawUrl);
        }

        protected void btnHiddenDelete_Click(object sender, EventArgs e)
        {
            try
            {
                string userId = hdnDeleteUserId.Value;

                // Debug logging
                System.Diagnostics.Debug.WriteLine($"Delete button clicked. User ID: {userId}");

                if (string.IsNullOrEmpty(userId))
                {
                    Session["PopupType"] = "error";
                    Session["PopupTitle"] = "Delete Failed";
                    Session["PopupMessage"] = "Invalid user ID - value is empty or null.";
                    Response.Redirect(Request.RawUrl);
                    return;
                }

                // Set the parameter and execute delete
                SqlDataSource1.DeleteParameters["USERID"].DefaultValue = userId;

                int rowsAffected = SqlDataSource1.Delete();

                System.Diagnostics.Debug.WriteLine($"Rows affected: {rowsAffected}");

                if (rowsAffected > 0)
                {
                    Session["PopupType"] = "success";
                    Session["PopupTitle"] = "User Deleted!";
                    Session["PopupMessage"] = "User has been successfully removed from the system.";
                }
                else
                {
                    Session["PopupType"] = "warning";
                    Session["PopupTitle"] = "No Changes Made";
                    Session["PopupMessage"] = "No user was deleted. The user may not exist or has already been removed.";
                }

                Response.Redirect(Request.RawUrl);
            }
            catch (Exception ex)
            {
                System.Diagnostics.Debug.WriteLine($"Delete error: {ex.Message}");
                System.Diagnostics.Debug.WriteLine($"Stack trace: {ex.StackTrace}");

                string errorMsg = ex.Message.Replace("'", "").Replace("\r", "").Replace("\n", " ");
                Session["PopupType"] = "error";
                Session["PopupTitle"] = "Delete Failed";
                Session["PopupMessage"] = $"Unable to delete user: {errorMsg}";
                Response.Redirect(Request.RawUrl);
            }
        }
    }
}
