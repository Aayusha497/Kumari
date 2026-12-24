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
    public partial class Hall : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {

        }

        //protected void GridView1_RowDeleting(object sender, GridViewDeleteEventArgs e)
        //{
        //    e.Cancel = true;

        //    try
        //    {
        //        decimal hallId = Convert.ToDecimal(GridView1.DataKeys[e.RowIndex].Value);
        //        ConnectionStringSettings css = ConfigurationManager.ConnectionStrings["ConnectionString"];
        //        DbProviderFactory factory = DbProviderFactories.GetFactory(css.ProviderName);

        //        using (DbConnection conn = factory.CreateConnection())
        //        {
        //            conn.ConnectionString = css.ConnectionString;
        //            conn.Open();

        //            // Delete from Hall_Table (child table)
        //            using (DbCommand cmd = conn.CreateCommand())
        //            {
        //                cmd.CommandText = "DELETE FROM \"HALL_TABLE\" WHERE \"HALLID\" = :ID";
        //                DbParameter p = cmd.CreateParameter();
        //                p.ParameterName = "ID";
        //                p.DbType = DbType.Decimal;
        //                p.Value = hallId;
        //                cmd.Parameters.Add(p);
        //                cmd.ExecuteNonQuery();
        //            }

        //            // Delete from Hall (parent table)
        //            using (DbCommand cmd = conn.CreateCommand())
        //            {
        //                cmd.CommandText = "DELETE FROM \"HALL\" WHERE \"HALLID\" = :ID";
        //                DbParameter p = cmd.CreateParameter();
        //                p.ParameterName = "ID";
        //                p.DbType = DbType.Decimal;
        //                p.Value = hallId;
        //                cmd.Parameters.Add(p);
        //                cmd.ExecuteNonQuery();
        //            }
        //        }

        //        ScriptManager.RegisterStartupScript(this, GetType(), "deleteSuccess",
        //            "alert('✓ Hall deleted successfully!');", true);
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
            // 1. Cancel the automatic delete to handle it manually
            e.Cancel = true;

            OracleConnection conn = null;
            OracleTransaction transaction = null;

            try
            {
                // 2. Get the Hall ID
                string hallId = GridView1.DataKeys[e.RowIndex].Value.ToString();

                // 3. Setup Connection
                string connString = ConfigurationManager.ConnectionStrings["ConnectionString"].ConnectionString;
                conn = new OracleConnection(connString);
                conn.Open();

                // 4. Start Transaction
                transaction = conn.BeginTransaction();

                using (OracleCommand cmd = conn.CreateCommand())
                {
                    cmd.Transaction = transaction;

                    // Define Parameter
                    cmd.Parameters.Add("ID", OracleType.Number).Value = Decimal.Parse(hallId);

                    // 5. Delete from all child tables identified in your Data Dictionary
                    string[] queries =
                    {
                // Table 16: Delete tickets associated with this Hall
                "DELETE FROM \"TICKET_TABLE\" WHERE \"HALLID\" = :ID",

                // Table 13: Delete show mappings for this Hall
                "DELETE FROM \"SHOW_TABLE\" WHERE \"HALLID\" = :ID",

                // Table 12: Delete complex schedule mappings for this Hall
                "DELETE FROM \"SHOW_MOVIE_CINEMA_HALL\" WHERE \"HALLID\" = :ID",

                // Table 10: Delete Hall_Table mappings
                "DELETE FROM \"HALL_TABLE\" WHERE \"HALLID\" = :ID",

                // Table 9: Delete Hall_movie_cinema mappings
                "DELETE FROM \"HALL_MOVIE_CINEMA\" WHERE \"HALLID\" = :ID",

                // Table 8: Finally, delete the Hall itself
                "DELETE FROM \"HALL\" WHERE \"HALLID\" = :ID"
            };

                    // 6. Execute queries
                    foreach (string query in queries)
                    {
                        cmd.CommandText = query;
                        cmd.ExecuteNonQuery();
                    }
                }

                // 7. Commit Transaction
                transaction.Commit();

                ScriptManager.RegisterStartupScript(this, GetType(), "deleteSuccess",
                    "alert('✓ Hall and all associated records deleted successfully!');", true);

                GridView1.DataBind();
            }
            catch (Exception ex)
            {
                // Rollback if error
                if (transaction != null) transaction.Rollback();

                string errorMsg = ex.Message.Replace("'", "").Replace("\n", " ");
                ScriptManager.RegisterStartupScript(this, GetType(), "deleteError",
                    $"alert('✗ Error: {errorMsg}');", true);
            }
            finally
            {
                // Close connection to prevent locks
                if (conn != null && conn.State == ConnectionState.Open)
                {
                    conn.Close();
                }
            }
        }
        protected void btnAddHall_Click(object sender, EventArgs e)
        {
            try
            {
                SqlDataSource1.InsertParameters["HALLID"].DefaultValue = txtHallId.Text;
                SqlDataSource1.InsertParameters["HALLNAME"].DefaultValue = txtHallName.Text;
                SqlDataSource1.InsertParameters["HALLNUMBER"].DefaultValue = txtHallNumber.Text;
                SqlDataSource1.InsertParameters["HALLTYPE"].DefaultValue = ddlHallType.SelectedValue;
                SqlDataSource1.InsertParameters["HALLCAPACITY"].DefaultValue = txtHallCapacity.Text;

                SqlDataSource1.Insert();

                lblHallMessage.Text = "Hall added successfully!";
                lblHallMessage.CssClass = "text-success";

                txtHallId.Text = "";
                txtHallName.Text = "";
                txtHallNumber.Text = "";
                ddlHallType.SelectedIndex = 0;
                txtHallCapacity.Text = "";

                GridView1.DataBind();

                ScriptManager.RegisterStartupScript(this, GetType(), "closeModal", "$('#addHallModal').modal('hide');", true);
            }
            catch (Exception ex)
            {
                lblHallMessage.Text = "Error: " + ex.Message;
                lblHallMessage.CssClass = "text-danger";
            }
        }
    }
}