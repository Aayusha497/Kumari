using System;
using System.Collections.Generic;
using System.Configuration;
using System.Data;
using System.Data.Common;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data.OracleClient;

namespace Kumari
{
    public partial class Ticket : System.Web.UI.Page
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

                // Escape special characters in strings for JavaScript
                title = title.Replace("\\", "\\\\").Replace("'", "\\'").Replace("\"", "\\\"").Replace("\r", "").Replace("\n", " ");
                message = message.Replace("\\", "\\\\").Replace("'", "\\'").Replace("\"", "\\\"").Replace("\r", "").Replace("\n", " ");

                // Show popup
                ScriptManager.RegisterStartupScript(this, GetType(), "sessionPopup",
                    $"showResultPopup('{type}', '{title}', '{message}');", true);
            }
        }

        //protected void GridView1_RowDeleting(object sender, GridViewDeleteEventArgs e)
        //{
        //    e.Cancel = true;

        //    try
        //    {
        //        decimal ticketId = Convert.ToDecimal(GridView1.DataKeys[e.RowIndex].Value);
        //        ConnectionStringSettings css = ConfigurationManager.ConnectionStrings["ConnectionString"];
        //        DbProviderFactory factory = DbProviderFactories.GetFactory(css.ProviderName);

        //        using (DbConnection conn = factory.CreateConnection())
        //        {
        //            conn.ConnectionString = css.ConnectionString;
        //            conn.Open();

        //            // Delete from Ticket_Table (child table)
        //            using (DbCommand cmd = conn.CreateCommand())
        //            {
        //                cmd.CommandText = "DELETE FROM \"TICKET_TABLE\" WHERE \"TICKETID\" = :ID";
        //                DbParameter p = cmd.CreateParameter();
        //                p.ParameterName = "ID";
        //                p.DbType = DbType.Decimal;
        //                p.Value = ticketId;
        //                cmd.Parameters.Add(p);
        //                cmd.ExecuteNonQuery();
        //            }

        //            // Delete from Ticket (parent table)
        //            using (DbCommand cmd = conn.CreateCommand())
        //            {
        //                cmd.CommandText = "DELETE FROM \"TICKET\" WHERE \"TICKETID\" = :ID";
        //                DbParameter p = cmd.CreateParameter();
        //                p.ParameterName = "ID";
        //                p.DbType = DbType.Decimal;
        //                p.Value = ticketId;
        //                cmd.Parameters.Add(p);
        //                cmd.ExecuteNonQuery();
        //            }
        //        }

        //        ScriptManager.RegisterStartupScript(this, GetType(), "deleteSuccess",
        //            "alert('✓ Ticket deleted successfully!');", true);
        //        GridView1.DataBind();
        //    }
        //    catch (Exception ex)
        //    {
        //        string errorMsg = ex.Message.Replace("'", "\\'").Replace("\r", "").Replace("\n", " ");
        //        ScriptManager.RegisterStartupScript(this, GetType(), "deleteError",
        //            $"alert('✗ Error: {errorMsg}');", true);
        //    }
        //}

        protected void GridView1_RowEditing(object sender, GridViewEditEventArgs e)
        {
            GridView1.EditIndex = e.NewEditIndex;
            GridView1.DataBind();
        }

        protected void GridView1_RowUpdating(object sender, GridViewUpdateEventArgs e)
        {
            try
            {
                // Extract values from TextBox controls in edit mode by finding them in the EditItemTemplate
                TextBox tbSeatNumber = (TextBox)GridView1.Rows[e.RowIndex].FindControl("txtSeatNumber");
                TextBox tbTicketType = (TextBox)GridView1.Rows[e.RowIndex].FindControl("txtTicketType");
                TextBox tbTicketPrice = (TextBox)GridView1.Rows[e.RowIndex].FindControl("txtTicketPrice");
                TextBox tbTicketStatus = (TextBox)GridView1.Rows[e.RowIndex].FindControl("txtTicketStatus");

                // Validate and update the NewValues collection with actual values
                if (tbSeatNumber != null)
                    e.NewValues["SEATNUMBER"] = tbSeatNumber.Text.Trim();

                if (tbTicketType != null)
                    e.NewValues["TICKETTYPE"] = tbTicketType.Text.Trim();

                if (tbTicketStatus != null)
                    e.NewValues["TICKETSTATUS"] = tbTicketStatus.Text.Trim();

                // Convert TICKETPRICE to decimal
                if (tbTicketPrice != null && decimal.TryParse(tbTicketPrice.Text.Trim(), out decimal price))
                {
                    e.NewValues["TICKETPRICE"] = price;
                }
                else
                {
                    throw new FormatException("Ticket Price must be a valid number.");
                }

                SqlDataSource1.Update();
                GridView1.EditIndex = -1;
                GridView1.DataBind();

                ShowPopup("success", "Ticket Updated!", "Ticket has been successfully updated.");
            }
            catch (Exception ex)
            {
                GridView1.EditIndex = -1;
                GridView1.DataBind();
                string errorMsg = ex.Message.Replace("\\", "\\\\").Replace("'", "\\'").Replace("\"", "\\\"").Replace("\r", "").Replace("\n", " ");
                ShowPopup("error", "Update Failed", $"Unable to update ticket: {errorMsg}");
            }
        }

        protected void GridView1_RowCancelingEdit(object sender, GridViewCancelEditEventArgs e)
        {
            GridView1.EditIndex = -1;
            GridView1.DataBind();
        }

        protected void GridView1_RowDataBound(object sender, GridViewRowEventArgs e)
        {
            // Apply bootstrap styling to textboxes in edit mode
            if (e.Row.RowType == DataControlRowType.DataRow && GridView1.EditIndex == e.Row.RowIndex)
            {
                e.Row.CssClass = "edit-row";

                // Style all TextBox controls to match Bootstrap form-control
                foreach (Control control in e.Row.Cells[8].Controls)
                {
                    if (control is TextBox tb)
                        tb.CssClass = "form-control form-control-sm";
                }
                foreach (Control control in e.Row.Cells[9].Controls)
                {
                    if (control is TextBox tb)
                        tb.CssClass = "form-control form-control-sm";
                }
                foreach (Control control in e.Row.Cells[10].Controls)
                {
                    if (control is TextBox tb)
                        tb.CssClass = "form-control form-control-sm";
                }
                foreach (Control control in e.Row.Cells[11].Controls)
                {
                    if (control is TextBox tb)
                        tb.CssClass = "form-control form-control-sm";
                }
            }
        }

        protected void btnHiddenDelete_Click(object sender, EventArgs e)
        {
            OracleConnection conn = null;
            OracleTransaction transaction = null;

            try
            {
                string ticketId = hdnDeleteTicketId.Value;
                if (string.IsNullOrEmpty(ticketId))
                {
                    Session["PopupType"] = "error";
                    Session["PopupTitle"] = "Delete Failed";
                    Session["PopupMessage"] = "Invalid ticket ID.";
                    Response.Redirect(Request.RawUrl);
                    return;
                }

                string connString = ConfigurationManager.ConnectionStrings["ConnectionString"].ConnectionString;
                conn = new OracleConnection(connString);
                conn.Open();
                transaction = conn.BeginTransaction();

                using (OracleCommand cmd = conn.CreateCommand())
                {
                    cmd.Transaction = transaction;
                    cmd.Parameters.Add("ID", OracleType.Number).Value = Decimal.Parse(ticketId);

                    string[] queries =
                    {
                        "DELETE FROM \"USER_TICKET\" WHERE \"TICKETID\" = :ID",
                        "DELETE FROM \"TICKET_TABLE\" WHERE \"TICKETID\" = :ID",
                        "DELETE FROM \"TICKET\" WHERE \"TICKETID\" = :ID"
                    };

                    foreach (string query in queries)
                    {
                        cmd.CommandText = query;
                        cmd.ExecuteNonQuery();
                    }
                }

                transaction.Commit();
                if (conn != null && conn.State == ConnectionState.Open) conn.Close();

                Session["PopupType"] = "success";
                Session["PopupTitle"] = "Ticket Deleted!";
                Session["PopupMessage"] = "Ticket and all associated records have been successfully removed.";
                Response.Redirect(Request.RawUrl);
            }
            catch (Exception ex)
            {
                if (transaction != null) transaction.Rollback();
                if (conn != null && conn.State == ConnectionState.Open) conn.Close();

                string errorMsg = ex.Message.Replace("'", "").Replace("\r", "").Replace("\n", " ");
                Session["PopupType"] = "error";
                Session["PopupTitle"] = "Delete Failed";
                Session["PopupMessage"] = $"Unable to delete ticket: {errorMsg}";
                Response.Redirect(Request.RawUrl);
            }
        }

        protected void btnAddTicket_Click(object sender, EventArgs e)
        {
            try
            {
                // Check if this form was already submitted (prevent duplicate insert)
                if (hdnTicketSubmitted.Value == "1")
                {
                    // Already processed - don't process again
                    return;
                }

                // Mark that we're processing this submission
                hdnTicketSubmitted.Value = "1";

                // Validate selections
                if (string.IsNullOrEmpty(ddlUser.SelectedValue))
                {
                    hdnTicketSubmitted.Value = "0";
                    UpdatePanel1.Update();
                    ShowPopup("error", "Validation Failed", "Please select a User.");
                    return;
                }
                if (string.IsNullOrEmpty(ddlMovie.SelectedValue))
                {
                    hdnTicketSubmitted.Value = "0";
                    UpdatePanel1.Update();
                    ShowPopup("error", "Validation Failed", "Please select a Movie.");
                    return;
                }
                if (string.IsNullOrEmpty(ddlCinema.SelectedValue))
                {
                    hdnTicketSubmitted.Value = "0";
                    UpdatePanel1.Update();
                    ShowPopup("error", "Validation Failed", "Please select a Cinema.");
                    return;
                }
                if (string.IsNullOrEmpty(ddlHall.SelectedValue))
                {
                    hdnTicketSubmitted.Value = "0";
                    UpdatePanel1.Update();
                    ShowPopup("error", "Validation Failed", "Please select a Hall.");
                    return;
                }
                if (string.IsNullOrEmpty(ddlShow.SelectedValue))
                {
                    hdnTicketSubmitted.Value = "0";
                    UpdatePanel1.Update();
                    ShowPopup("error", "Validation Failed", "Please select a Show.");
                    return;
                }
                if (string.IsNullOrEmpty(ddlSeat.SelectedValue))
                {
                    hdnTicketSubmitted.Value = "0";
                    UpdatePanel1.Update();
                    ShowPopup("error", "Validation Failed", "Please select a Seat. If no seats are available, all seats for this show may already be booked.");
                    return;
                }
                if (string.IsNullOrEmpty(ddlTicketType.SelectedValue))
                {
                    hdnTicketSubmitted.Value = "0";
                    UpdatePanel1.Update();
                    ShowPopup("error", "Validation Failed", "Please select a Ticket Type.");
                    return;
                }

                decimal ticketPrice = GetPriceForTicketType(ddlTicketType.SelectedValue);
                string ticketStatus = hdnTicketStatus.Value; // "Booked"

                // Get next Ticket ID
                decimal ticketId = GetNextTicketId();

                string connString = ConfigurationManager.ConnectionStrings["ConnectionString"].ConnectionString;
                OracleConnection conn = new OracleConnection(connString);
                conn.Open();
                OracleTransaction transaction = conn.BeginTransaction();

                try
                {
                    // Insert into TICKET table
                    using (OracleCommand cmd = conn.CreateCommand())
                    {
                        cmd.Transaction = transaction;
                        cmd.CommandText = "INSERT INTO \"TICKET\" (\"TICKETID\", \"TICKETPRICE\", \"TICKETSTATUS\", \"SEATNUMBER\", \"TICKETTYPE\") VALUES (:TICKETID, :PRICE, :STATUS, :SEAT, :TYPE)";
                        cmd.Parameters.Add("TICKETID", OracleType.Number).Value = ticketId;
                        cmd.Parameters.Add("PRICE", OracleType.Number).Value = ticketPrice;
                        cmd.Parameters.Add("STATUS", OracleType.VarChar).Value = ticketStatus;
                        cmd.Parameters.Add("SEAT", OracleType.VarChar).Value = ddlSeat.SelectedValue;
                        cmd.Parameters.Add("TYPE", OracleType.VarChar).Value = ddlTicketType.SelectedValue;
                        cmd.ExecuteNonQuery();
                    }

                    // Insert into TICKET_TABLE (user association with show, cinema, and hall details)
                    using (OracleCommand cmd = conn.CreateCommand())
                    {
                        cmd.Transaction = transaction;
                        cmd.CommandText = "INSERT INTO \"TICKET_TABLE\" (\"TICKETID\", \"USERID\", \"MOVIEID\", \"SHOWID\", \"CINEMAID\", \"HALLID\", \"PURCHASEDATE\") VALUES (:TICKETID, :USERID, :MOVIEID, :SHOWID, :CINEMAID, :HALLID, SYSDATE)";
                        cmd.Parameters.Add("TICKETID", OracleType.Number).Value = ticketId;
                        cmd.Parameters.Add("USERID", OracleType.Number).Value = Convert.ToDecimal(ddlUser.SelectedValue);
                        cmd.Parameters.Add("MOVIEID", OracleType.Number).Value = Convert.ToDecimal(ddlMovie.SelectedValue);
                        cmd.Parameters.Add("SHOWID", OracleType.Number).Value = Convert.ToDecimal(ddlShow.SelectedValue);
                        cmd.Parameters.Add("CINEMAID", OracleType.Number).Value = Convert.ToDecimal(ddlCinema.SelectedValue);
                        cmd.Parameters.Add("HALLID", OracleType.Number).Value = Convert.ToDecimal(ddlHall.SelectedValue);
                        cmd.ExecuteNonQuery();
                    }

                    transaction.Commit();
                    conn.Close();

                    // Success - clear form
                    ClearTicketForm();
                    hdnTicketSubmitted.Value = "0";

                    // Update the UpdatePanel to allow JavaScript to execute (but don't rebind GridView)
                    UpdatePanel1.Update();

                    ShowPopup("success", "Ticket Created!", $"Ticket #{ticketId} has been successfully created for {ddlUser.SelectedItem.Text}.");
                }
                catch (Exception ex)
                {
                    transaction.Rollback();
                    conn.Close();
                    hdnTicketSubmitted.Value = "0";
                    throw ex;
                }
            }
            catch (Exception ex)
            {
                hdnTicketSubmitted.Value = "0";
                string errorMsg = ex.Message.Replace("\\", "\\\\").Replace("'", "\\'").Replace("\"", "\\\"").Replace("\r", "").Replace("\n", " ");
                UpdatePanel1.Update();
                ShowPopup("error", "Ticket Creation Failed", $"Unable to create ticket: {errorMsg}");
            }
        }

        private void ClearTicketForm()
        {
            ddlUser.SelectedIndex = 0;
            ddlMovie.SelectedIndex = 0;
            ddlCinema.SelectedIndex = 0;
            ddlHall.SelectedIndex = 0;
            ddlShow.SelectedIndex = 0;
            ddlSeat.Items.Clear();
            ddlSeat.Items.Insert(0, new ListItem("-- Select Seat --", ""));
            ddlTicketType.SelectedIndex = 0;
            lblCalculatedPrice.Text = "0.00";
        }

        private void ShowPopup(string type, string title, string message)
        {
            // Escape special characters for JavaScript
            title = title.Replace("\\", "\\\\").Replace("'", "\\'").Replace("\"", "\\\"").Replace("\r", "").Replace("\n", " ");
            message = message.Replace("\\", "\\\\").Replace("'", "\\'").Replace("\"", "\\\"").Replace("\r", "").Replace("\n", " ");

            // Show popup
            ScriptManager.RegisterStartupScript(this, GetType(), "showPopup",
                $"showResultPopup('{type}', '{title}', '{message}');", true);
        }

        protected void ddlMovie_SelectedIndexChanged(object sender, EventArgs e)
        {
            // Clear dependent dropdowns when movie changes
            ddlCinema.SelectedIndex = 0;
            ddlHall.SelectedIndex = 0;
            ddlShow.SelectedIndex = 0;
            ddlSeat.Items.Clear();
            ddlSeat.Items.Insert(0, new ListItem("-- Select Seat --", ""));
            lblCalculatedPrice.Text = "0.00";

            // Rebind dependent data sources (DataBind automatically clears old items and refreshes)
            ddlCinema.DataBind();
            UpdatePanel1.Update();
        }

        protected void ddlCinema_SelectedIndexChanged(object sender, EventArgs e)
        {
            // Clear dependent dropdowns when cinema changes
            ddlHall.SelectedIndex = 0;
            ddlShow.SelectedIndex = 0;
            ddlSeat.Items.Clear();
            ddlSeat.Items.Insert(0, new ListItem("-- Select Seat --", ""));

            // Rebind dependent data sources (DataBind automatically clears old items and refreshes)
            ddlHall.DataBind();
            UpdatePanel1.Update();
        }

        protected void ddlHall_SelectedIndexChanged(object sender, EventArgs e)
        {
            // Clear dependent dropdowns when hall changes
            ddlShow.SelectedIndex = 0;
            ddlSeat.Items.Clear();
            ddlSeat.Items.Insert(0, new ListItem("-- Select Seat --", ""));

            // Rebind shows (DataBind automatically clears old items and refreshes)
            ddlShow.DataBind();
            UpdatePanel1.Update();
        }

        protected void ddlShow_SelectedIndexChanged(object sender, EventArgs e)
        {
            // Populate available seats based on selected show/hall
            PopulateAvailableSeats();
            UpdatePanel1.Update();
        }

        private void PopulateAvailableSeats()
        {
            ddlSeat.Items.Clear();
            ddlSeat.Items.Insert(0, new ListItem("-- Select Seat --", ""));

            if (string.IsNullOrEmpty(ddlShow.SelectedValue) || string.IsNullOrEmpty(ddlHall.SelectedValue))
                return;

            try
            {
                string connString = ConfigurationManager.ConnectionStrings["ConnectionString"].ConnectionString;
                using (OracleConnection conn = new OracleConnection(connString))
                {
                    conn.Open();

                    // Get hall capacity
                    int hallCapacity = 0;
                    using (OracleCommand cmd = conn.CreateCommand())
                    {
                        cmd.CommandText = "SELECT \"HALLCAPACITY\" FROM \"HALL\" WHERE \"HALLID\" = :HALLID";
                        cmd.Parameters.Add("HALLID", OracleType.Number).Value = Convert.ToDecimal(ddlHall.SelectedValue);
                        object result = cmd.ExecuteScalar();
                        if (result != null && int.TryParse(result.ToString(), out int capacity))
                            hallCapacity = capacity;
                    }

                    // If capacity is 0 or not found, use default capacity of 100
                    if (hallCapacity <= 0)
                        hallCapacity = 100;

                    // Get booked seats for this show/hall
                    HashSet<string> bookedSeats = new HashSet<string>();
                    using (OracleCommand cmd = conn.CreateCommand())
                    {
                        cmd.CommandText = @"
                            SELECT DISTINCT T.""SEATNUMBER""
                            FROM ""TICKET"" T
                            INNER JOIN ""TICKET_TABLE"" TT ON T.""TICKETID"" = TT.""TICKETID""
                            INNER JOIN ""SHOW_MOVIE_CINEMA_HALL"" SMCH ON TT.""MOVIEID"" = SMCH.""MOVIEID""
                            WHERE SMCH.""SHOWID"" = :SHOWID 
                            AND SMCH.""HALLID"" = :HALLID
                            AND T.""TICKETSTATUS"" IN ('Booked', 'Paid')";
                        cmd.Parameters.Add("SHOWID", OracleType.Number).Value = Convert.ToDecimal(ddlShow.SelectedValue);
                        cmd.Parameters.Add("HALLID", OracleType.Number).Value = Convert.ToDecimal(ddlHall.SelectedValue);

                        using (OracleDataReader reader = cmd.ExecuteReader())
                        {
                            while (reader.Read())
                            {
                                string seatNumber = reader["SEATNUMBER"].ToString();
                                bookedSeats.Add(seatNumber);
                            }
                        }
                    }

                    // Generate available seats based on capacity
                    List<string> allSeats = GenerateSeatsFromCapacity(hallCapacity);
                    foreach (string seat in allSeats)
                    {
                        if (!bookedSeats.Contains(seat))
                        {
                            ddlSeat.Items.Add(new ListItem(seat, seat));
                        }
                    }

                    // If no seats available, add a message
                    if (ddlSeat.Items.Count <= 1)
                    {
                        ddlSeat.Items.Add(new ListItem("(No seats available)", ""));
                    }
                }
            }
            catch (Exception ex)
            {
                // Log error but don't fail - show empty list with message
                System.Diagnostics.Debug.WriteLine("Error populating seats: " + ex.Message);
                ddlSeat.Items.Add(new ListItem("(Error loading seats)", ""));
            }
        }

        private List<string> GenerateSeatsFromCapacity(int capacity)
        {
            List<string> seats = new List<string>();
            int seatsPerRow = 20;
            char[] rows = { 'A', 'B', 'C', 'D', 'E', 'F', 'G', 'H', 'I', 'J' };

            int seatCount = 0;
            int rowIndex = 0;

            while (seatCount < capacity && rowIndex < rows.Length)
            {
                for (int j = 1; j <= seatsPerRow && seatCount < capacity; j++)
                {
                    seats.Add(rows[rowIndex] + j.ToString());
                    seatCount++;
                }
                rowIndex++;
            }

            return seats;
        }

        protected void ddlTicketType_SelectedIndexChanged(object sender, EventArgs e)
        {
            // Calculate price based on ticket type
            decimal price = GetPriceForTicketType(ddlTicketType.SelectedValue);
            lblCalculatedPrice.Text = price.ToString("F2");

            // Re-register JavaScript to update UI
            ScriptManager.RegisterStartupScript(this, GetType(), "updatePrice", "updatePriceDisplay();", true);
            UpdatePanel1.Update();
        }

        private decimal GetPriceForTicketType(string ticketType)
        {
            switch (ticketType)
            {
                case "Standard":
                    return 500;
                case "VIP":
                    return 750;
                case "Premium":
                    return 1000;
                case "IMAX":
                    return 1500;
                default:
                    return 0;
            }
        }

        private decimal GetNextTicketId()
        {
            string connString = ConfigurationManager.ConnectionStrings["ConnectionString"].ConnectionString;
            using (OracleConnection conn = new OracleConnection(connString))
            {
                conn.Open();
                using (OracleCommand cmd = conn.CreateCommand())
                {
                    cmd.CommandText = "SELECT NVL(MAX(\"TICKETID\"), 0) + 1 FROM \"TICKET\"";
                    return Convert.ToDecimal(cmd.ExecuteScalar());
                }
            }
        }
    }
}