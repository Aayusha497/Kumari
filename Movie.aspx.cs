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
    public partial class Movie : System.Web.UI.Page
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

        //protected void GridView1_RowDeleting(object sender, GridViewDeleteEventArgs e)
        //{
        //    e.Cancel = true;

        //    try
        //    {
        //        decimal movieId = Convert.ToDecimal(GridView1.DataKeys[e.RowIndex].Value);
        //        ConnectionStringSettings css = ConfigurationManager.ConnectionStrings["ConnectionString"];
        //        DbProviderFactory factory = DbProviderFactories.GetFactory(css.ProviderName);

        //        using (DbConnection conn = factory.CreateConnection())
        //        {
        //            conn.ConnectionString = css.ConnectionString;
        //            conn.Open();

        //            // Delete child records first to avoid FK constraint errors
        //            using (DbCommand cmd = conn.CreateCommand())
        //            {
        //                // Delete from Movie_Table (child table)
        //                cmd.CommandText = "DELETE FROM \"MOVIE_TABLE\" WHERE \"MOVIEID\" = :ID";
        //                DbParameter p = cmd.CreateParameter();
        //                p.ParameterName = "ID";
        //                p.DbType = DbType.Decimal;
        //                p.Value = movieId;
        //                cmd.Parameters.Add(p);
        //                cmd.ExecuteNonQuery();
        //            }

        //            // Delete from Movie (parent table)
        //            using (DbCommand cmd = conn.CreateCommand())
        //            {
        //                cmd.CommandText = "DELETE FROM \"MOVIE\" WHERE \"MOVIEID\" = :ID";
        //                DbParameter p = cmd.CreateParameter();
        //                p.ParameterName = "ID";
        //                p.DbType = DbType.Decimal;
        //                p.Value = movieId;
        //                cmd.Parameters.Add(p);
        //                cmd.ExecuteNonQuery();
        //            }
        //        }

        //        ScriptManager.RegisterStartupScript(this, GetType(), "deleteSuccess",
        //            "alert('✓ Movie deleted successfully!');", true);
        //        GridView1.DataBind();
        //    }
        //    catch (Exception ex)
        //    {
        //        string errorMsg = ex.Message.Replace("'", "\\'").Replace("\r", "").Replace("\n", " ");
        //        ScriptManager.RegisterStartupScript(this, GetType(), "deleteError",
        //            $"alert('✗ Error: {errorMsg}');", true);
        //    }
        //}

        protected void GridView1_RowDeleting(object sender, GridViewDeleteEventArgs e)
        {
            // This event is no longer used - we use btnHiddenDelete_Click instead
            e.Cancel = true;
        }

        protected void btnHiddenDelete_Click(object sender, EventArgs e)
        {
            try
            {
                string movieId = hdnDeleteMovieId.Value;

                System.Diagnostics.Debug.WriteLine($"Delete button clicked. Movie ID: {movieId}");

                if (string.IsNullOrEmpty(movieId))
                {
                    Session["PopupType"] = "error";
                    Session["PopupTitle"] = "Delete Failed";
                    Session["PopupMessage"] = "Invalid movie ID - value is empty or null.";
                    Response.Redirect(Request.RawUrl);
                    return;
                }

                decimal movieIdDecimal = Convert.ToDecimal(movieId);

                ConnectionStringSettings css = ConfigurationManager.ConnectionStrings["ConnectionString"];
                DbProviderFactory factory = DbProviderFactories.GetFactory(css.ProviderName);

                using (DbConnection conn = factory.CreateConnection())
                {
                    conn.ConnectionString = css.ConnectionString;
                    conn.Open();

                    string[] queries =
                    {
                        "DELETE FROM \"TICKET_TABLE\" WHERE \"MOVIEID\" = :ID",
                        "DELETE FROM \"SHOW_TABLE\" WHERE \"MOVIEID\" = :ID",
                        "DELETE FROM \"SHOW_MOVIE_CINEMA_HALL\" WHERE \"MOVIEID\" = :ID",
                        "DELETE FROM \"HALL_TABLE\" WHERE \"MOVIEID\" = :ID",
                        "DELETE FROM \"HALL_MOVIE_CINEMA\" WHERE \"MOVIEID\" = :ID",
                        "DELETE FROM \"CINEMA_TABLE\" WHERE \"MOVIEID\" = :ID",
                        "DELETE FROM \"CINEMA_MOVIE\" WHERE \"MOVIEID\" = :ID",
                        "DELETE FROM \"MOVIE_TABLE\" WHERE \"MOVIEID\" = :ID",
                        "DELETE FROM \"MOVIE\" WHERE \"MOVIEID\" = :ID"
                    };

                    foreach (string q in queries)
                    {
                        using (DbCommand cmd = conn.CreateCommand())
                        {
                            cmd.CommandText = q;
                            DbParameter p = cmd.CreateParameter();
                            p.ParameterName = "ID";
                            p.DbType = DbType.Decimal;
                            p.Value = movieIdDecimal;
                            cmd.Parameters.Add(p);
                            cmd.ExecuteNonQuery();
                        }
                    }
                }

                Session["PopupType"] = "success";
                Session["PopupTitle"] = "Movie Deleted!";
                Session["PopupMessage"] = "Movie has been successfully removed from the system.";
                Response.Redirect(Request.RawUrl);
            }
            catch (Exception ex)
            {
                System.Diagnostics.Debug.WriteLine($"Delete error: {ex.Message}");

                string errorMsg = ex.Message.Replace("'", "").Replace("\r", "").Replace("\n", " ");
                Session["PopupType"] = "error";
                Session["PopupTitle"] = "Delete Failed";
                Session["PopupMessage"] = $"Unable to delete movie: {errorMsg}";
                Response.Redirect(Request.RawUrl);
            }
        }

        


    //    protected void GridView1_RowDeleting(object sender, GridViewDeleteEventArgs e)
    //{
    //    // 1. Stop the GridView from trying to delete automatically
    //    e.Cancel = true;

    //    OracleConnection conn = null;
    //    OracleTransaction transaction = null;

    //    try
    //    {
    //        // 2. Get the Movie ID
    //        string movieId = GridView1.DataKeys[e.RowIndex].Value.ToString();

    //        // 3. Setup Connection
    //        string connString = ConfigurationManager.ConnectionStrings["ConnectionString"].ConnectionString;
    //        conn = new OracleConnection(connString);
    //        conn.Open();

    //        // 4. Start Transaction (Ensures either ALL delete, or NONE delete)
    //        transaction = conn.BeginTransaction();

    //        using (OracleCommand cmd = conn.CreateCommand())
    //        {
    //            cmd.Transaction = transaction;

    //            // Add the Parameter once
    //            cmd.Parameters.Add("ID", OracleType.Number).Value = Decimal.Parse(movieId);

    //            // --- DELETE ORDER: Child tables first, Parent last ---

    //            // 1. Cinema_Table (Where Movie is linked)
    //            cmd.CommandText = "DELETE FROM \"CINEMA_TABLE\" WHERE \"MOVIEID\" = :ID";
    //            cmd.ExecuteNonQuery();

    //            // 2. Show_Table (Shows playing this movie)
    //            cmd.CommandText = "DELETE FROM \"SHOW_TABLE\" WHERE \"MOVIEID\" = :ID";
    //            cmd.ExecuteNonQuery();

    //            // 3. Ticket_Table (Tickets for this movie)
    //            cmd.CommandText = "DELETE FROM \"TICKET_TABLE\" WHERE \"MOVIEID\" = :ID";
    //            cmd.ExecuteNonQuery();

    //            // 4. Cinema_Movie (Link between Cinema and Movie)
    //            cmd.CommandText = "DELETE FROM \"CINEMA_MOVIE\" WHERE \"MOVIEID\" = :ID";
    //            cmd.ExecuteNonQuery();

    //            // 5. Hall_Table (If applicable)
    //            cmd.CommandText = "DELETE FROM \"HALL_TABLE\" WHERE \"MOVIEID\" = :ID";
    //            cmd.ExecuteNonQuery();

    //            // 6. Hall_Movie_Cinema (If applicable)
    //            cmd.CommandText = "DELETE FROM \"HALL_MOVIE_CINEMA\" WHERE \"MOVIEID\" = :ID";
    //            cmd.ExecuteNonQuery();

    //            // 7. Show_movie_cinema_hall (If applicable)
    //            cmd.CommandText = "DELETE FROM \"SHOW_MOVIE_CINEMA_HALL\" WHERE \"MOVIEID\" = :ID";
    //            cmd.ExecuteNonQuery();

    //            // 8. Movie_Table (Your linking table)
    //            cmd.CommandText = "DELETE FROM \"MOVIE_TABLE\" WHERE \"MOVIEID\" = :ID";
    //            cmd.ExecuteNonQuery();

    //            // --- FINAL DELETE ---

    //            // 9. The Movie Itself
    //            cmd.CommandText = "DELETE FROM \"MOVIE\" WHERE \"MOVIEID\" = :ID";
    //            int rowsAffected = cmd.ExecuteNonQuery();

    //            if (rowsAffected > 0)
    //            {
    //                // Success! Commit changes.
    //                transaction.Commit();

    //                ScriptManager.RegisterStartupScript(this, GetType(), "delSuccess",
    //                    "alert('Movie Deleted Successfully');", true);

    //                // Refresh the Grid
    //                GridView1.DataBind();
    //            }
    //            else
    //            {
    //                // ID wasn't found in the main table?
    //                transaction.Rollback();
    //                ScriptManager.RegisterStartupScript(this, GetType(), "delFail",
    //                    "alert('Movie ID not found in database.');", true);
    //            }
    //        }
    //    }
    //    catch (Exception ex)
    //    {
    //        // If anything fails, undo everything
    //        if (transaction != null) transaction.Rollback();

    //        // Show the specific error
    //        string err = ex.Message.Replace("'", "").Replace("\n", "");
    //        ScriptManager.RegisterStartupScript(this, GetType(), "delError",
    //            $"alert('Error: {err}');", true);
    //    }
    //    finally
    //    {
    //        // Close connection to prevent "Pending" hangs in the future
    //        if (conn != null && conn.State == ConnectionState.Open)
    //        {
    //            conn.Close();
    //        }
    //    }
    //}



        protected void btnAddMovie_Click(object sender, EventArgs e)
        {
            try
            {
                SqlDataSource1.InsertParameters["MOVIEID"].DefaultValue = txtMovieId.Text;
                SqlDataSource1.InsertParameters["MOVIETITLE"].DefaultValue = txtMovieTitle.Text;
                SqlDataSource1.InsertParameters["MOVIEDURATION"].DefaultValue = txtMovieDuration.Text;
                SqlDataSource1.InsertParameters["RELEASEDATE"].DefaultValue = DateTime.Parse(txtReleaseDate.Text).ToString();
                SqlDataSource1.InsertParameters["MOVIEGENRE"].DefaultValue = ddlMovieGenre.SelectedValue;

                SqlDataSource1.Insert();

                lblMovieMessage.Text = "Movie added successfully!";
                lblMovieMessage.CssClass = "text-success";

                txtMovieId.Text = "";
                txtMovieTitle.Text = "";
                txtMovieDuration.Text = "";
                txtReleaseDate.Text = "";
                ddlMovieGenre.SelectedIndex = 0;

                GridView1.DataBind();

                ScriptManager.RegisterStartupScript(this, GetType(), "closeModal", "$('#addMovieModal').modal('hide');", true);
            }
            catch (Exception ex)
            {
                lblMovieMessage.Text = "Error: " + ex.Message;
                lblMovieMessage.CssClass = "text-danger";
            }
        }
    }
}