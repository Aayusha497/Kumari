using System;
using System.Configuration;
using System.Data;
using System.Data.OracleClient;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace Kumari
{
    public partial class TheaterCityHall : System.Web.UI.Page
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

        // ==============================================
        // 1. ADD METHODS
        // ==============================================

        protected void btnAddCinema_Click(object sender, EventArgs e)
        {
            OracleConnection conn = null;
            try
            {
                // First, check if Cinema ID already exists
                string cinemaIdToCheck = txtCinemaId.Text.Trim();

                if (CheckCinemaIdExists(cinemaIdToCheck))
                {
                    // Cinema ID already exists - show error message
                    lblCinemaMessage.Text = $"Cinema ID '{cinemaIdToCheck}' already exists. Please use a different Cinema ID.";
                    lblCinemaMessage.CssClass = "text-danger";
                    return;
                }

                string connString = ConfigurationManager.ConnectionStrings["ConnectionString"].ConnectionString;
                conn = new OracleConnection(connString);
                conn.Open();

                using (OracleCommand cmd = conn.CreateCommand())
                {
                    // FIXED: Properly parse the time string so Oracle accepts it without ORA-01843 error.
                    // The HTML input returns "08:40". We add ":00" to make it "08:40:00" for the database TO_DATE function.
                    string timeInput = txtOpeningTime.Text;
                    if (timeInput.Length == 5) timeInput += ":00";

                    cmd.CommandText = "INSERT INTO \"CINEMA\" (\"CINEMAID\", \"CINEMANAME\", \"CINEMALOCATION\", \"CONTACTNUMBER\", \"OPENINGTIME\") VALUES (:P_ID, :P_NAME, :P_LOC, :P_CONT, TO_DATE(:P_TIME, 'HH24:MI:SS'))";

                    cmd.Parameters.Add("P_ID", OracleType.Number).Value = Decimal.Parse(txtCinemaId.Text);
                    cmd.Parameters.Add("P_NAME", OracleType.VarChar).Value = txtCinemaName.Text;
                    cmd.Parameters.Add("P_LOC", OracleType.VarChar).Value = txtCinemaLocation.Text;
                    cmd.Parameters.Add("P_CONT", OracleType.VarChar).Value = txtContactNumber.Text;
                    cmd.Parameters.Add("P_TIME", OracleType.VarChar).Value = timeInput;

                    cmd.ExecuteNonQuery();
                }

                lblCinemaMessage.Text = "Cinema added successfully!";
                lblCinemaMessage.CssClass = "text-success";
                GridViewCinema.DataBind();

                txtCinemaId.Text = ""; txtCinemaName.Text = ""; txtCinemaLocation.Text = ""; txtContactNumber.Text = ""; txtOpeningTime.Text = "";
                ScriptManager.RegisterStartupScript(this, GetType(), "closeModal", "$('#addCinemaModal').modal('hide');", true);
            }
            catch (Exception ex)
            {
                lblCinemaMessage.Text = "Error: " + ex.Message;
                lblCinemaMessage.CssClass = "text-danger";
            }
            finally { if (conn != null) conn.Close(); }
        }

        protected void btnAddHall_Click(object sender, EventArgs e)
        {
            OracleConnection conn = null;
            try
            {
                // First, check if Hall ID already exists
                string hallIdToCheck = txtHallId.Text.Trim();

                if (CheckHallIdExists(hallIdToCheck))
                {
                    // Hall ID already exists - show error message
                    lblHallMessage.Text = $"Hall ID '{hallIdToCheck}' already exists. Please use a different Hall ID.";
                    lblHallMessage.CssClass = "text-danger";
                    return;
                }

                string connString = ConfigurationManager.ConnectionStrings["ConnectionString"].ConnectionString;
                conn = new OracleConnection(connString);
                conn.Open();

                using (OracleCommand cmd = conn.CreateCommand())
                {
                    // FIXED: ORA-01745 "invalid bind variable". Changed parameter name from :NUMBER to :P_NUM to avoid Oracle reserved keyword.
                    cmd.CommandText = "INSERT INTO \"HALL\" (\"HALLID\", \"HALLNAME\", \"HALLNUMBER\", \"HALLTYPE\", \"HALLCAPACITY\") VALUES (:P_ID, :P_NAME, :P_NUM, :P_TYPE, :P_CAP)";

                    cmd.Parameters.Add("P_ID", OracleType.Number).Value = Decimal.Parse(txtHallId.Text);
                    cmd.Parameters.Add("P_NAME", OracleType.VarChar).Value = txtHallName.Text;
                    cmd.Parameters.Add("P_NUM", OracleType.Number).Value = Decimal.Parse(txtHallNumber.Text);
                    cmd.Parameters.Add("P_TYPE", OracleType.VarChar).Value = ddlHallType.SelectedValue;
                    cmd.Parameters.Add("P_CAP", OracleType.Number).Value = Decimal.Parse(txtHallCapacity.Text);

                    cmd.ExecuteNonQuery();
                }

                lblHallMessage.Text = "Hall added successfully!";
                lblHallMessage.CssClass = "text-success";
                GridViewHall.DataBind();

                txtHallId.Text = ""; txtHallName.Text = ""; txtHallNumber.Text = ""; ddlHallType.SelectedIndex = 0; txtHallCapacity.Text = "";
                ScriptManager.RegisterStartupScript(this, GetType(), "closeModal", "$('#addHallModal').modal('hide');", true);
            }
            catch (Exception ex)
            {
                lblHallMessage.Text = "Error: " + ex.Message;
                lblHallMessage.CssClass = "text-danger";
            }
            finally { if (conn != null) conn.Close(); }
        }

        protected void btnAddEntry_Click(object sender, EventArgs e)
        {
            OracleConnection conn = null;
            try
            {
                string connString = ConfigurationManager.ConnectionStrings["ConnectionString"].ConnectionString;
                conn = new OracleConnection(connString);
                conn.Open();

                using (OracleCommand cmd = conn.CreateCommand())
                {
                    cmd.CommandText = "INSERT INTO \"HALL_TABLE\" (\"CINEMAID\", \"HALLID\", \"USERID\", \"MOVIEID\") VALUES (:CID, :HID, 1, 1)";

                    cmd.Parameters.Add("CID", OracleType.Number).Value = Decimal.Parse(ddlCinema.SelectedValue);
                    cmd.Parameters.Add("HID", OracleType.Number).Value = Decimal.Parse(ddlHall.SelectedValue);

                    cmd.ExecuteNonQuery();
                }

                lblRelationMessage.Text = "Entry added successfully!";
                lblRelationMessage.CssClass = "text-success";
                GridView1.DataBind();

                ScriptManager.RegisterStartupScript(this, GetType(), "closeModal", "$('#addRelationModal').modal('hide');", true);
            }
            catch (Exception ex)
            {
                lblRelationMessage.Text = "Error: " + ex.Message;
                lblRelationMessage.CssClass = "text-danger";
            }
            finally { if (conn != null) conn.Close(); }
        }

        // ==============================================
        // 2. DELETE METHODS (With Constraints Handled)
        // ==============================================

        protected void GridViewCinema_RowDeleting(object sender, GridViewDeleteEventArgs e)
        {
            // This event is no longer used - we use btnHiddenDeleteCinema_Click instead
            e.Cancel = true;
        }

        protected void GridViewHall_RowDeleting(object sender, GridViewDeleteEventArgs e)
        {
            // This event is no longer used - we use btnHiddenDeleteHall_Click instead
            e.Cancel = true;
        }

        protected void btnHiddenDeleteCinema_Click(object sender, EventArgs e)
        {
            try
            {
                string cinemaId = hdnDeleteCinemaId.Value;
                if (string.IsNullOrEmpty(cinemaId))
                {
                    Session["PopupType"] = "error";
                    Session["PopupTitle"] = "Delete Failed";
                    Session["PopupMessage"] = "Invalid cinema ID.";
                    Response.Redirect(Request.RawUrl);
                    return;
                }

                OracleConnection conn = null;
                OracleTransaction transaction = null;

                string connString = ConfigurationManager.ConnectionStrings["ConnectionString"].ConnectionString;
                conn = new OracleConnection(connString);
                conn.Open();
                transaction = conn.BeginTransaction();

                using (OracleCommand cmd = conn.CreateCommand())
                {
                    cmd.Transaction = transaction;
                    cmd.Parameters.Add("ID", OracleType.Number).Value = Decimal.Parse(cinemaId);

                    cmd.CommandText = "DELETE FROM \"TICKET_TABLE\" WHERE \"CINEMAID\" = :ID"; cmd.ExecuteNonQuery();
                    cmd.CommandText = "DELETE FROM \"SHOW_TABLE\" WHERE \"CINEMAID\" = :ID"; cmd.ExecuteNonQuery();
                    cmd.CommandText = "DELETE FROM \"SHOW_MOVIE_CINEMA_HALL\" WHERE \"CINEMAID\" = :ID"; cmd.ExecuteNonQuery();
                    cmd.CommandText = "DELETE FROM \"HALL_TABLE\" WHERE \"CINEMAID\" = :ID"; cmd.ExecuteNonQuery();
                    cmd.CommandText = "DELETE FROM \"HALL_MOVIE_CINEMA\" WHERE \"CINEMAID\" = :ID"; cmd.ExecuteNonQuery();
                    cmd.CommandText = "DELETE FROM \"CINEMA_TABLE\" WHERE \"CINEMAID\" = :ID"; cmd.ExecuteNonQuery();
                    cmd.CommandText = "DELETE FROM \"CINEMA_MOVIE\" WHERE \"CINEMAID\" = :ID"; cmd.ExecuteNonQuery();
                    cmd.CommandText = "DELETE FROM \"CINEMA\" WHERE \"CINEMAID\" = :ID"; cmd.ExecuteNonQuery();
                }

                transaction.Commit();
                if (conn != null && conn.State == ConnectionState.Open) conn.Close();

                Session["PopupType"] = "success";
                Session["PopupTitle"] = "Cinema Deleted!";
                Session["PopupMessage"] = "Cinema and all associated records have been successfully removed.";
                Response.Redirect(Request.RawUrl);
            }
            catch (Exception ex)
            {
                string errorMsg = ex.Message.Replace("'", "").Replace("\r", "").Replace("\n", " ");
                Session["PopupType"] = "error";
                Session["PopupTitle"] = "Delete Failed";
                Session["PopupMessage"] = $"Unable to delete cinema: {errorMsg}";
                Response.Redirect(Request.RawUrl);
            }
        }

        protected void btnHiddenDeleteHall_Click(object sender, EventArgs e)
        {
            try
            {
                string hallId = hdnDeleteHallId.Value;
                if (string.IsNullOrEmpty(hallId))
                {
                    Session["PopupType"] = "error";
                    Session["PopupTitle"] = "Delete Failed";
                    Session["PopupMessage"] = "Invalid hall ID.";
                    Response.Redirect(Request.RawUrl);
                    return;
                }

                OracleConnection conn = null;
                OracleTransaction transaction = null;

                string connString = ConfigurationManager.ConnectionStrings["ConnectionString"].ConnectionString;
                conn = new OracleConnection(connString);
                conn.Open();
                transaction = conn.BeginTransaction();

                using (OracleCommand cmd = conn.CreateCommand())
                {
                    cmd.Transaction = transaction;
                    cmd.Parameters.Add("ID", OracleType.Number).Value = Decimal.Parse(hallId);

                    cmd.CommandText = "DELETE FROM \"TICKET_TABLE\" WHERE \"HALLID\" = :ID"; cmd.ExecuteNonQuery();
                    cmd.CommandText = "DELETE FROM \"SHOW_TABLE\" WHERE \"HALLID\" = :ID"; cmd.ExecuteNonQuery();
                    cmd.CommandText = "DELETE FROM \"SHOW_MOVIE_CINEMA_HALL\" WHERE \"HALLID\" = :ID"; cmd.ExecuteNonQuery();
                    cmd.CommandText = "DELETE FROM \"HALL_TABLE\" WHERE \"HALLID\" = :ID"; cmd.ExecuteNonQuery();
                    cmd.CommandText = "DELETE FROM \"HALL_MOVIE_CINEMA\" WHERE \"HALLID\" = :ID"; cmd.ExecuteNonQuery();
                    cmd.CommandText = "DELETE FROM \"HALL\" WHERE \"HALLID\" = :ID"; cmd.ExecuteNonQuery();
                }

                transaction.Commit();
                if (conn != null && conn.State == ConnectionState.Open) conn.Close();

                Session["PopupType"] = "success";
                Session["PopupTitle"] = "Hall Deleted!";
                Session["PopupMessage"] = "Hall and all associated records have been successfully removed.";
                Response.Redirect(Request.RawUrl);
            }
            catch (Exception ex)
            {
                string errorMsg = ex.Message.Replace("'", "").Replace("\r", "").Replace("\n", " ");
                Session["PopupType"] = "error";
                Session["PopupTitle"] = "Delete Failed";
                Session["PopupMessage"] = $"Unable to delete hall: {errorMsg}";
                Response.Redirect(Request.RawUrl);
            }
        }

        private void RunComplexDelete(string id, string type)
        {
            OracleConnection conn = null;
            OracleTransaction transaction = null;

            try
            {
                string connString = ConfigurationManager.ConnectionStrings["ConnectionString"].ConnectionString;
                conn = new OracleConnection(connString);
                conn.Open();
                transaction = conn.BeginTransaction();

                using (OracleCommand cmd = conn.CreateCommand())
                {
                    cmd.Transaction = transaction;
                    cmd.Parameters.Add("ID", OracleType.Number).Value = Decimal.Parse(id);

                    if (type == "CINEMA")
                    {
                        cmd.CommandText = "DELETE FROM \"TICKET_TABLE\" WHERE \"CINEMAID\" = :ID"; cmd.ExecuteNonQuery();
                        cmd.CommandText = "DELETE FROM \"SHOW_TABLE\" WHERE \"CINEMAID\" = :ID"; cmd.ExecuteNonQuery();
                        cmd.CommandText = "DELETE FROM \"SHOW_MOVIE_CINEMA_HALL\" WHERE \"CINEMAID\" = :ID"; cmd.ExecuteNonQuery();
                        cmd.CommandText = "DELETE FROM \"HALL_TABLE\" WHERE \"CINEMAID\" = :ID"; cmd.ExecuteNonQuery();
                        cmd.CommandText = "DELETE FROM \"HALL_MOVIE_CINEMA\" WHERE \"CINEMAID\" = :ID"; cmd.ExecuteNonQuery();
                        cmd.CommandText = "DELETE FROM \"CINEMA_TABLE\" WHERE \"CINEMAID\" = :ID"; cmd.ExecuteNonQuery();
                        cmd.CommandText = "DELETE FROM \"CINEMA_MOVIE\" WHERE \"CINEMAID\" = :ID"; cmd.ExecuteNonQuery();
                        cmd.CommandText = "DELETE FROM \"CINEMA\" WHERE \"CINEMAID\" = :ID"; cmd.ExecuteNonQuery();
                    }
                    else if (type == "HALL")
                    {
                        cmd.CommandText = "DELETE FROM \"TICKET_TABLE\" WHERE \"HALLID\" = :ID"; cmd.ExecuteNonQuery();
                        cmd.CommandText = "DELETE FROM \"SHOW_TABLE\" WHERE \"HALLID\" = :ID"; cmd.ExecuteNonQuery();
                        cmd.CommandText = "DELETE FROM \"SHOW_MOVIE_CINEMA_HALL\" WHERE \"HALLID\" = :ID"; cmd.ExecuteNonQuery();
                        cmd.CommandText = "DELETE FROM \"HALL_TABLE\" WHERE \"HALLID\" = :ID"; cmd.ExecuteNonQuery();
                        cmd.CommandText = "DELETE FROM \"HALL_MOVIE_CINEMA\" WHERE \"HALLID\" = :ID"; cmd.ExecuteNonQuery();
                        cmd.CommandText = "DELETE FROM \"HALL\" WHERE \"HALLID\" = :ID"; cmd.ExecuteNonQuery();
                    }
                }

                transaction.Commit();
                ScriptManager.RegisterStartupScript(this, GetType(), "delSuccess", "alert('✓ Deleted successfully!');", true);
            }
            catch (Exception ex)
            {
                if (transaction != null) transaction.Rollback();
                string err = ex.Message.Replace("'", "").Replace("\n", " ");
                ScriptManager.RegisterStartupScript(this, GetType(), "delError", $"alert('✗ Error: {err}');", true);
            }
            finally
            {
                if (conn != null && conn.State == ConnectionState.Open) conn.Close();
            }
        }

        // Combined View Unlink Handler
        protected void GridView1_RowDeleting(object sender, GridViewDeleteEventArgs e)
        {
            // This event is no longer used - we use btnHiddenDeleteRelation_Click instead
            e.Cancel = true;
        }

        protected void btnHiddenDeleteRelation_Click(object sender, EventArgs e)
        {
            OracleConnection conn = null;

            try
            {
                string relationId = hdnDeleteRelationId.Value;
                if (string.IsNullOrEmpty(relationId))
                {
                    Session["PopupType"] = "error";
                    Session["PopupTitle"] = "Unlink Failed";
                    Session["PopupMessage"] = "Invalid relation ID.";
                    Response.Redirect(Request.RawUrl);
                    return;
                }

                string connString = ConfigurationManager.ConnectionStrings["ConnectionString"].ConnectionString;

                conn = new OracleConnection(connString);
                conn.Open();

                using (OracleCommand cmd = conn.CreateCommand())
                {
                    cmd.CommandText = "DELETE FROM \"HALL_TABLE\" WHERE ROWID = :RELID";
                    cmd.Parameters.Add("RELID", OracleType.VarChar).Value = relationId;
                    cmd.ExecuteNonQuery();
                }

                if (conn != null && conn.State == ConnectionState.Open) conn.Close();

                Session["PopupType"] = "success";
                Session["PopupTitle"] = "Unlinked Successfully!";
                Session["PopupMessage"] = "The hall has been successfully unlinked from the cinema.";
                Response.Redirect(Request.RawUrl);
            }
            catch (Exception ex)
            {
                if (conn != null && conn.State == ConnectionState.Open) conn.Close();

                string errorMsg = ex.Message.Replace("'", "").Replace("\r", "").Replace("\n", " ");
                Session["PopupType"] = "error";
                Session["PopupTitle"] = "Unlink Failed";
                Session["PopupMessage"] = $"Unable to unlink: {errorMsg}";
                Response.Redirect(Request.RawUrl);
            }
        }

        // ==============================================
        // VALIDATION METHODS
        // ==============================================

        // Check if Cinema ID already exists
        private bool CheckCinemaIdExists(string cinemaId)
        {
            using (var conn = new OracleConnection(
                ConfigurationManager.ConnectionStrings["ConnectionString"].ConnectionString))
            {
                conn.Open();
                using (var cmd = new OracleCommand(
                    "SELECT COUNT(*) FROM \"CINEMA\" WHERE \"CINEMAID\" = :CINEMAID", conn))
                {
                    cmd.Parameters.Add("CINEMAID", OracleType.Number).Value = decimal.Parse(cinemaId);
                    int count = Convert.ToInt32(cmd.ExecuteScalar());
                    return count > 0;
                }
            }
        }

        // Check if Hall ID already exists
        private bool CheckHallIdExists(string hallId)
        {
            using (var conn = new OracleConnection(
                ConfigurationManager.ConnectionStrings["ConnectionString"].ConnectionString))
            {
                conn.Open();
                using (var cmd = new OracleCommand(
                    "SELECT COUNT(*) FROM \"HALL\" WHERE \"HALLID\" = :HALLID", conn))
                {
                    cmd.Parameters.Add("HALLID", OracleType.Number).Value = decimal.Parse(hallId);
                    int count = Convert.ToInt32(cmd.ExecuteScalar());
                    return count > 0;
                }
            }
        }
    }
}