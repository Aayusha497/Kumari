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
    public partial class Cinema : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {

        }

        //protected void GridView1_RowDeleting(object sender, GridViewDeleteEventArgs e)
        //{
        //    e.Cancel = true;

        //    try
        //    {
        //        decimal cinemaId = Convert.ToDecimal(GridView1.DataKeys[e.RowIndex].Value);
        //        ConnectionStringSettings css = ConfigurationManager.ConnectionStrings["ConnectionString"];
        //        DbProviderFactory factory = DbProviderFactories.GetFactory(css.ProviderName);

        //        using (DbConnection conn = factory.CreateConnection())
        //        {
        //            conn.ConnectionString = css.ConnectionString;
        //            conn.Open();

        //            // Delete from Cinema_Table (child table)
        //            using (DbCommand cmd = conn.CreateCommand())
        //            {
        //                cmd.CommandText = "DELETE FROM \"CINEMA_TABLE\" WHERE \"CINEMAID\" = :ID";
        //                DbParameter p = cmd.CreateParameter();
        //                p.ParameterName = "ID";
        //                p.DbType = DbType.Decimal;
        //                p.Value = cinemaId;
        //                cmd.Parameters.Add(p);
        //                cmd.ExecuteNonQuery();
        //            }

        //            // Delete from Cinema (parent table)
        //            using (DbCommand cmd = conn.CreateCommand())
        //            {
        //                cmd.CommandText = "DELETE FROM \"CINEMA\" WHERE \"CINEMAID\" = :ID";
        //                DbParameter p = cmd.CreateParameter();
        //                p.ParameterName = "ID";
        //                p.DbType = DbType.Decimal;
        //                p.Value = cinemaId;
        //                cmd.Parameters.Add(p);
        //                cmd.ExecuteNonQuery();
        //            }
        //        }

        //        ScriptManager.RegisterStartupScript(this, GetType(), "deleteSuccess",
        //            "alert('✓ Cinema deleted successfully!');", true);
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
            // 1. Cancel the default delete behavior
            e.Cancel = true;

            OracleConnection conn = null;
            OracleTransaction transaction = null;

            try
            {
                // 2. Get the Cinema ID
                string cinemaId = GridView1.DataKeys[e.RowIndex].Value.ToString();

                // 3. Setup Connection
                string connString = ConfigurationManager.ConnectionStrings["ConnectionString"].ConnectionString;
                conn = new OracleConnection(connString);
                conn.Open();

                // 4. Start Transaction (Crucial for data safety)
                transaction = conn.BeginTransaction();

                using (OracleCommand cmd = conn.CreateCommand())
                {
                    cmd.Transaction = transaction;

                    // Define the parameter once
                    cmd.Parameters.Add("ID", OracleType.Number).Value = Decimal.Parse(cinemaId);

                    // 5. Define all queries based on your Data Dictionary
                    // We must delete from these tables BEFORE deleting the Cinema
                    string[] queries =
                    {
                // Delete tickets associated with this cinema (Table 16)
                "DELETE FROM \"TICKET_TABLE\" WHERE \"CINEMAID\" = :ID",
                
                // Delete shows linked to this cinema (Table 13)
                "DELETE FROM \"SHOW_TABLE\" WHERE \"CINEMAID\" = :ID",
                
                // Delete complex show schedule links (Table 12)
                "DELETE FROM \"SHOW_MOVIE_CINEMA_HALL\" WHERE \"CINEMAID\" = :ID",
                
                // Delete halls linked to this cinema (Table 10)
                "DELETE FROM \"HALL_TABLE\" WHERE \"CINEMAID\" = :ID",
                
                // Delete hall-movie links (Table 9)
                "DELETE FROM \"HALL_MOVIE_CINEMA\" WHERE \"CINEMAID\" = :ID",
                
                // Delete cinema-user-movie links (Table 7)
                "DELETE FROM \"CINEMA_TABLE\" WHERE \"CINEMAID\" = :ID",
                
                // Delete cinema-movie links (Table 6)
                "DELETE FROM \"CINEMA_MOVIE\" WHERE \"CINEMAID\" = :ID",

                // Finally: Delete the Cinema itself (Table 5)
                "DELETE FROM \"CINEMA\" WHERE \"CINEMAID\" = :ID"
            };

                    // 6. Execute all queries in order
                    foreach (string query in queries)
                    {
                        cmd.CommandText = query;
                        cmd.ExecuteNonQuery();
                    }
                }

                // 7. Commit changes if everything succeeded
                transaction.Commit();

                ScriptManager.RegisterStartupScript(this, GetType(), "deleteSuccess",
                    "alert('✓ Cinema and all associated records deleted successfully!');", true);

                GridView1.DataBind();
            }
            catch (Exception ex)
            {
                // If any step fails, undo everything so data isn't corrupted
                if (transaction != null) transaction.Rollback();

                string errorMsg = ex.Message.Replace("'", "").Replace("\n", " ");
                ScriptManager.RegisterStartupScript(this, GetType(), "deleteError",
                    $"alert('✗ Error: {errorMsg}');", true);
            }
            finally
            {
                // Always close the connection to prevent "Pending" locks
                if (conn != null && conn.State == ConnectionState.Open)
                {
                    conn.Close();
                }
            }
        }

        protected void btnAddCinema_Click(object sender, EventArgs e)
        {
            try
            {
                SqlDataSource1.InsertParameters["CINEMAID"].DefaultValue = txtCinemaId.Text;
                SqlDataSource1.InsertParameters["CINEMANAME"].DefaultValue = txtCinemaName.Text;
                SqlDataSource1.InsertParameters["CINEMALOCATION"].DefaultValue = txtCinemaLocation.Text;
                SqlDataSource1.InsertParameters["CONTACTNUMBER"].DefaultValue = txtContactNumber.Text;

                // Convert time string (HH:mm) to a format Oracle accepts
                // Just send the time string as-is, Oracle will handle it as VARCHAR2
                SqlDataSource1.InsertParameters["OPENINGTIME"].DefaultValue = txtOpeningTime.Text;

                SqlDataSource1.Insert();

                lblCinemaMessage.Text = "Cinema added successfully!";
                lblCinemaMessage.CssClass = "text-success";

                txtCinemaId.Text = "";
                txtCinemaName.Text = "";
                txtCinemaLocation.Text = "";
                txtContactNumber.Text = "";
                txtOpeningTime.Text = "";

                GridView1.DataBind();

                ScriptManager.RegisterStartupScript(this, GetType(), "closeModal", "$('#addCinemaModal').modal('hide');", true);
            }
            catch (Exception ex)
            {
                lblCinemaMessage.Text = "Error: " + ex.Message;
                lblCinemaMessage.CssClass = "text-danger";
            }
        }
    }
}