using System;
using System.Configuration;
using System.Data;
using System.Data.OracleClient;
using System.Globalization;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace Kumari
{
    public partial class Show : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (Session["PopupType"] != null)
            {
                string type = Session["PopupType"].ToString();
                string title = Session["PopupTitle"].ToString();
                string message = Session["PopupMessage"].ToString();

                Session.Remove("PopupType");
                Session.Remove("PopupTitle");
                Session.Remove("PopupMessage");

                ScriptManager.RegisterStartupScript(this, GetType(), "sessionPopup",
                    "window.setTimeout(function(){ showResultPopup('" +
                    type.Replace("'", "") + "', '" +
                    title.Replace("'", "") + "', '" +
                    message.Replace("'", "") + "'); }, 300);", true);
            }
        }

        private string ToOracleDate(string raw)
        {
            raw = raw.Trim();
            if (raw.Contains(" "))
                raw = raw.Substring(0, raw.IndexOf(" ")).Trim();

            string[] formats = {
                "MM/dd/yyyy", "yyyy-MM-dd", "dd/MM/yyyy",
                "M/d/yyyy", "d/M/yyyy", "MM-dd-yyyy",
                "dd-MM-yyyy", "yyyy/MM/dd"
            };

            DateTime result;
            if (DateTime.TryParseExact(raw, formats,
                CultureInfo.InvariantCulture, DateTimeStyles.None, out result))
            {
                return result.ToString("dd-MMM-yyyy", CultureInfo.InvariantCulture).ToUpper();
            }

            return DateTime.Parse(raw, CultureInfo.InvariantCulture)
                           .ToString("dd-MMM-yyyy", CultureInfo.InvariantCulture).ToUpper();
        }

        protected void btnAddSchedule_Click(object sender, EventArgs e)
        {
            if (Session["AddScheduleLock"] != null && (bool)Session["AddScheduleLock"] == true)
                return;

            Session["AddScheduleLock"] = true;

            OracleConnection conn = null;
            OracleTransaction transaction = null;

            try
            {
                if (string.IsNullOrWhiteSpace(txtScheduleShowDate.Text) ||
                    string.IsNullOrWhiteSpace(txtScheduleStartTime.Text) ||
                    string.IsNullOrWhiteSpace(txtScheduleEndTime.Text) ||
                    string.IsNullOrWhiteSpace(ddlMovie.SelectedValue) ||
                    string.IsNullOrWhiteSpace(ddlCinema.SelectedValue) ||
                    string.IsNullOrWhiteSpace(ddlHall.SelectedValue))
                {
                    Session["PopupType"] = "error";
                    Session["PopupTitle"] = "Validation Error";
                    Session["PopupMessage"] = "All fields are required.";
                    Response.Redirect(Request.RawUrl, false);
                    Context.ApplicationInstance.CompleteRequest();
                    return;
                }

                string oracleDate = ToOracleDate(txtScheduleShowDate.Text.Trim());
                string startTime = txtScheduleStartTime.Text.Trim();
                string endTime = txtScheduleEndTime.Text.Trim();

                decimal movieId = Decimal.Parse(ddlMovie.SelectedValue);
                decimal cinemaId = Decimal.Parse(ddlCinema.SelectedValue);
                decimal hallId = Decimal.Parse(ddlHall.SelectedValue);

                string connString = ConfigurationManager.ConnectionStrings["ConnectionString"].ConnectionString;
                conn = new OracleConnection(connString);
                conn.Open();
                transaction = conn.BeginTransaction();

                using (OracleCommand cmd = conn.CreateCommand())
                {
                    cmd.Transaction = transaction;
                    cmd.CommandText =
                        "SELECT COUNT(*) " +
                        "FROM \"SHOW\" S " +
                        "INNER JOIN \"SHOW_MOVIE_CINEMA_HALL\" SMCH ON S.\"SHOWID\" = SMCH.\"SHOWID\" " +
                        "WHERE S.\"SHOWDATE\" = TO_DATE(:SHOWDATE, 'DD-MON-YYYY') " +
                        "AND S.\"STARTTIME\" = :STARTTIME " +
                        "AND S.\"ENDTIME\" = :ENDTIME " +
                        "AND SMCH.\"MOVIEID\" = :MOVIEID " +
                        "AND SMCH.\"CINEMAID\" = :CINEMAID " +
                        "AND SMCH.\"HALLID\" = :HALLID";

                    cmd.Parameters.Add("SHOWDATE", OracleType.VarChar).Value = oracleDate;
                    cmd.Parameters.Add("STARTTIME", OracleType.VarChar).Value = startTime;
                    cmd.Parameters.Add("ENDTIME", OracleType.VarChar).Value = endTime;
                    cmd.Parameters.Add("MOVIEID", OracleType.Number).Value = movieId;
                    cmd.Parameters.Add("CINEMAID", OracleType.Number).Value = cinemaId;
                    cmd.Parameters.Add("HALLID", OracleType.Number).Value = hallId;

                    int existingCount = Convert.ToInt32(cmd.ExecuteScalar());

                    if (existingCount > 0)
                    {
                        transaction.Rollback();
                        Session["PopupType"] = "error";
                        Session["PopupTitle"] = "Duplicate Schedule";
                        Session["PopupMessage"] = "This exact schedule already exists.";
                        Response.Redirect(Request.RawUrl, false);
                        Context.ApplicationInstance.CompleteRequest();
                        return;
                    }
                }

                decimal nextShowId;

                using (OracleCommand cmd = conn.CreateCommand())
                {
                    cmd.Transaction = transaction;
                    cmd.CommandText = "SELECT SHOW_SEQ.NEXTVAL FROM DUAL";
                    nextShowId = Convert.ToDecimal(cmd.ExecuteScalar());
                }

                using (OracleCommand cmd = conn.CreateCommand())
                {
                    cmd.Transaction = transaction;
                    cmd.CommandText =
                        "INSERT INTO \"SHOW\" (\"SHOWID\", \"SHOWDATE\", \"STARTTIME\", \"ENDTIME\") " +
                        "VALUES (:SHOWID, TO_DATE(:SHOWDATE, 'DD-MON-YYYY'), :STARTTIME, :ENDTIME)";

                    cmd.Parameters.Add("SHOWID", OracleType.Number).Value = nextShowId;
                    cmd.Parameters.Add("SHOWDATE", OracleType.VarChar).Value = oracleDate;
                    cmd.Parameters.Add("STARTTIME", OracleType.VarChar).Value = startTime;
                    cmd.Parameters.Add("ENDTIME", OracleType.VarChar).Value = endTime;

                    cmd.ExecuteNonQuery();
                }

                using (OracleCommand cmd = conn.CreateCommand())
                {
                    cmd.Transaction = transaction;
                    cmd.CommandText =
                        "INSERT INTO \"SHOW_MOVIE_CINEMA_HALL\" (\"SHOWID\", \"MOVIEID\", \"CINEMAID\", \"HALLID\") " +
                        "VALUES (:SHOWID, :MOVIEID, :CINEMAID, :HALLID)";

                    cmd.Parameters.Add("SHOWID", OracleType.Number).Value = nextShowId;
                    cmd.Parameters.Add("MOVIEID", OracleType.Number).Value = movieId;
                    cmd.Parameters.Add("CINEMAID", OracleType.Number).Value = cinemaId;
                    cmd.Parameters.Add("HALLID", OracleType.Number).Value = hallId;

                    cmd.ExecuteNonQuery();
                }

                transaction.Commit();

                Session["PopupType"] = "success";
                Session["PopupTitle"] = "Schedule Created!";
                Session["PopupMessage"] = $"Schedule entry for Show #{nextShowId} has been successfully created.";

                Response.Redirect(Request.RawUrl, false);
                Context.ApplicationInstance.CompleteRequest();
            }
            catch (Exception ex)
            {
                if (transaction != null)
                    transaction.Rollback();

                Session["PopupType"] = "error";
                Session["PopupTitle"] = "Create Failed";
                Session["PopupMessage"] = ex.Message.Replace("'", "").Replace("\r", " ").Replace("\n", " ");

                Response.Redirect(Request.RawUrl, false);
                Context.ApplicationInstance.CompleteRequest();
            }
            finally
            {
                Session["AddScheduleLock"] = false;

                if (conn != null && conn.State == ConnectionState.Open)
                    conn.Close();
            }
        }

        protected void GridViewCombined_RowDeleting(object sender, GridViewDeleteEventArgs e)
        {
            e.Cancel = true;
        }

        protected void GridViewCombined_RowEditing(object sender, GridViewEditEventArgs e)
        {
            GridViewCombined.EditIndex = e.NewEditIndex;
            GridViewCombined.DataBind();
        }

        protected void GridViewCombined_RowCancelingEdit(object sender, GridViewCancelEditEventArgs e)
        {
            GridViewCombined.EditIndex = -1;
            GridViewCombined.DataBind();
        }

        protected void GridViewCombined_RowUpdating(object sender, GridViewUpdateEventArgs e)
        {
            OracleConnection conn = null;
            OracleTransaction transaction = null;

            try
            {
                e.Cancel = true;

                string relationId = GridViewCombined.DataKeys[e.RowIndex].Value.ToString();
                GridViewRow row = GridViewCombined.Rows[e.RowIndex];

                DropDownList ddlEditMovie = (DropDownList)row.FindControl("ddlEditMovie");
                DropDownList ddlEditCinema = (DropDownList)row.FindControl("ddlEditCinema");
                DropDownList ddlEditHall = (DropDownList)row.FindControl("ddlEditHall");
                TextBox txtEditShowDate = (TextBox)row.FindControl("txtEditShowDate");
                TextBox txtEditStartTime = (TextBox)row.FindControl("txtEditStartTime");
                TextBox txtEditEndTime = (TextBox)row.FindControl("txtEditEndTime");

                if (ddlEditMovie == null || ddlEditCinema == null || ddlEditHall == null ||
                    txtEditShowDate == null || txtEditStartTime == null || txtEditEndTime == null)
                {
                    Session["PopupType"] = "error";
                    Session["PopupTitle"] = "Update Failed";
                    Session["PopupMessage"] = "Could not find edit controls.";
                    Response.Redirect(Request.RawUrl, false);
                    Context.ApplicationInstance.CompleteRequest();
                    return;
                }

                if (string.IsNullOrWhiteSpace(txtEditShowDate.Text) ||
                    string.IsNullOrWhiteSpace(txtEditStartTime.Text) ||
                    string.IsNullOrWhiteSpace(txtEditEndTime.Text) ||
                    string.IsNullOrWhiteSpace(ddlEditMovie.SelectedValue) ||
                    string.IsNullOrWhiteSpace(ddlEditCinema.SelectedValue) ||
                    string.IsNullOrWhiteSpace(ddlEditHall.SelectedValue))
                {
                    Session["PopupType"] = "error";
                    Session["PopupTitle"] = "Validation Error";
                    Session["PopupMessage"] = "All fields are required.";
                    Response.Redirect(Request.RawUrl, false);
                    Context.ApplicationInstance.CompleteRequest();
                    return;
                }

                string oracleDate = ToOracleDate(txtEditShowDate.Text.Trim());
                string startTime = txtEditStartTime.Text.Trim();
                string endTime = txtEditEndTime.Text.Trim();

                string connString = ConfigurationManager.ConnectionStrings["ConnectionString"].ConnectionString;
                conn = new OracleConnection(connString);
                conn.Open();
                transaction = conn.BeginTransaction();

                string showId = "";

                using (OracleCommand cmd = conn.CreateCommand())
                {
                    cmd.Transaction = transaction;
                    cmd.CommandText = "SELECT SHOWID FROM SHOW_MOVIE_CINEMA_HALL WHERE ROWID = :RID";
                    cmd.Parameters.Add("RID", OracleType.VarChar).Value = relationId;

                    object result = cmd.ExecuteScalar();
                    if (result != null)
                        showId = result.ToString();
                }

                if (string.IsNullOrEmpty(showId))
                    throw new Exception("Could not find matching show record.");

                using (OracleCommand cmd = conn.CreateCommand())
                {
                    cmd.Transaction = transaction;
                    cmd.CommandText =
                        "UPDATE \"SHOW\" SET \"SHOWDATE\" = TO_DATE(:P_DATE, 'DD-MON-YYYY'), " +
                        "\"STARTTIME\" = :P_START, \"ENDTIME\" = :P_END WHERE \"SHOWID\" = :P_ID";

                    cmd.Parameters.Add("P_DATE", OracleType.VarChar).Value = oracleDate;
                    cmd.Parameters.Add("P_START", OracleType.VarChar).Value = startTime;
                    cmd.Parameters.Add("P_END", OracleType.VarChar).Value = endTime;
                    cmd.Parameters.Add("P_ID", OracleType.Number).Value = Decimal.Parse(showId);

                    cmd.ExecuteNonQuery();
                }

                using (OracleCommand cmd = conn.CreateCommand())
                {
                    cmd.Transaction = transaction;
                    cmd.CommandText = "DELETE FROM \"SHOW_MOVIE_CINEMA_HALL\" WHERE \"SHOWID\" = :SID";
                    cmd.Parameters.Add("SID", OracleType.Number).Value = Decimal.Parse(showId);
                    cmd.ExecuteNonQuery();
                }

                using (OracleCommand cmd = conn.CreateCommand())
                {
                    cmd.Transaction = transaction;
                    cmd.CommandText =
                        "INSERT INTO \"SHOW_MOVIE_CINEMA_HALL\" (\"SHOWID\", \"MOVIEID\", \"CINEMAID\", \"HALLID\") " +
                        "VALUES (:SID, :MID, :CID, :HID)";

                    cmd.Parameters.Add("SID", OracleType.Number).Value = Decimal.Parse(showId);
                    cmd.Parameters.Add("MID", OracleType.Number).Value = Decimal.Parse(ddlEditMovie.SelectedValue);
                    cmd.Parameters.Add("CID", OracleType.Number).Value = Decimal.Parse(ddlEditCinema.SelectedValue);
                    cmd.Parameters.Add("HID", OracleType.Number).Value = Decimal.Parse(ddlEditHall.SelectedValue);

                    cmd.ExecuteNonQuery();
                }

                transaction.Commit();

                Session["PopupType"] = "success";
                Session["PopupTitle"] = "Schedule Updated!";
                Session["PopupMessage"] = "Schedule entry has been successfully updated.";

                Response.Redirect(Request.RawUrl, false);
                Context.ApplicationInstance.CompleteRequest();
            }
            catch (Exception ex)
            {
                if (transaction != null)
                    transaction.Rollback();

                Session["PopupType"] = "error";
                Session["PopupTitle"] = "Update Failed";
                Session["PopupMessage"] = ex.Message.Replace("'", "").Replace("\n", "").Replace("\r", "");

                Response.Redirect(Request.RawUrl, false);
                Context.ApplicationInstance.CompleteRequest();
            }
            finally
            {
                if (conn != null && conn.State == ConnectionState.Open)
                    conn.Close();
            }
        }

        protected void GridViewCombined_RowDataBound(object sender, GridViewRowEventArgs e)
        {
            if (e.Row.RowType == DataControlRowType.DataRow)
            {
                if (GridViewCombined.EditIndex == e.Row.RowIndex)
                {
                    e.Row.CssClass = "edit-row";

                    DropDownList ddlEditMovie = (DropDownList)e.Row.FindControl("ddlEditMovie");
                    DropDownList ddlEditCinema = (DropDownList)e.Row.FindControl("ddlEditCinema");
                    DropDownList ddlEditHall = (DropDownList)e.Row.FindControl("ddlEditHall");

                    if (ddlEditMovie != null) ddlEditMovie.CssClass = "form-select form-select-sm";
                    if (ddlEditCinema != null) ddlEditCinema.CssClass = "form-select form-select-sm";
                    if (ddlEditHall != null) ddlEditHall.CssClass = "form-select form-select-sm";

                    if (e.Row.DataItem != null)
                    {
                        DataRow dr = ((DataRowView)e.Row.DataItem).Row;

                        if (ddlEditMovie != null && dr.Table.Columns.Contains("MOVIEID"))
                            ddlEditMovie.SelectedValue = dr["MOVIEID"].ToString();

                        if (ddlEditCinema != null && dr.Table.Columns.Contains("CINEMAID"))
                            ddlEditCinema.SelectedValue = dr["CINEMAID"].ToString();

                        if (ddlEditHall != null && dr.Table.Columns.Contains("HALLID"))
                            ddlEditHall.SelectedValue = dr["HALLID"].ToString();
                    }
                }
            }
        }

        protected void btnHiddenDeleteSchedule_Click(object sender, EventArgs e)
        {
            OracleConnection conn = null;
            OracleTransaction transaction = null;

            try
            {
                string relationId = hdnDeleteScheduleId.Value;
                if (string.IsNullOrEmpty(relationId))
                {
                    Session["PopupType"] = "error";
                    Session["PopupTitle"] = "Delete Failed";
                    Session["PopupMessage"] = "Invalid schedule ID.";
                    Response.Redirect(Request.RawUrl);
                    return;
                }

                string connString = ConfigurationManager.ConnectionStrings["ConnectionString"].ConnectionString;
                conn = new OracleConnection(connString);
                conn.Open();
                transaction = conn.BeginTransaction();

                string showId = "";

                using (OracleCommand cmd = conn.CreateCommand())
                {
                    cmd.Transaction = transaction;
                    cmd.CommandText = "SELECT SHOWID FROM \"SHOW_MOVIE_CINEMA_HALL\" WHERE ROWID = :RELID";
                    cmd.Parameters.Add("RELID", OracleType.VarChar).Value = relationId;

                    object result = cmd.ExecuteScalar();
                    if (result != null)
                        showId = result.ToString();
                }

                if (string.IsNullOrEmpty(showId))
                    throw new Exception("Could not find the schedule record.");

                using (OracleCommand cmd = conn.CreateCommand())
                {
                    cmd.Transaction = transaction;
                    cmd.Parameters.Add("ID", OracleType.Number).Value = Decimal.Parse(showId);

                    string[] queries = {
                        "DELETE FROM \"TICKET_TABLE\" WHERE \"SHOWID\" = :ID",
                        "DELETE FROM \"SHOW_TABLE\" WHERE \"SHOWID\" = :ID",
                        "DELETE FROM \"SHOW_MOVIE_CINEMA_HALL\" WHERE \"SHOWID\" = :ID",
                        "DELETE FROM \"SHOW\" WHERE \"SHOWID\" = :ID"
                    };

                    foreach (string q in queries)
                    {
                        cmd.CommandText = q;
                        cmd.ExecuteNonQuery();
                    }
                }

                transaction.Commit();

                Session["PopupType"] = "success";
                Session["PopupTitle"] = "Schedule Deleted!";
                Session["PopupMessage"] = "Schedule entry has been successfully removed.";
                Response.Redirect(Request.RawUrl);
            }
            catch (Exception ex)
            {
                if (transaction != null)
                    transaction.Rollback();

                string err = ex.Message.Replace("'", "").Replace("\r", "").Replace("\n", " ");
                Session["PopupType"] = "error";
                Session["PopupTitle"] = "Delete Failed";
                Session["PopupMessage"] = $"Unable to delete schedule: {err}";
                Response.Redirect(Request.RawUrl);
            }
            finally
            {
                if (conn != null && conn.State == ConnectionState.Open)
                    conn.Close();
            }
        }
    }
}