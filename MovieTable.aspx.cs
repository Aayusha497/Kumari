using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data;
using System.Configuration;


namespace Kumari
{

    public partial class MovieTable : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                // SqlDataSource controls handle data binding automatically
            }
        }

        protected void btnInsert_Click(object sender, EventArgs e)
        {
            lblMessage.Text = "Please use SqlDataSource for insert operations with Oracle.";
            lblMessage.ForeColor = System.Drawing.Color.Red;
        }

        protected void GridViewMovieTable_RowDeleted(object sender, GridViewDeletedEventArgs e)
        {
            if (e.Exception == null)
            {
                lblMessage.Text = "Record deleted successfully!";
                lblMessage.ForeColor = System.Drawing.Color.Green;
            }
            else
            {
                lblMessage.Text = "Error deleting record: " + e.Exception.Message;
                lblMessage.ForeColor = System.Drawing.Color.Red;
                e.ExceptionHandled = true;
            }
        }
    }
}