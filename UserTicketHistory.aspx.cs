using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data;

namespace Kumari
{
    public partial class UserTicketHistory : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            // Hide GridView by default on page load
            if (!IsPostBack)
            {
                GridViewTicketHistory.Visible = false;
            }
        }

        protected void ddlUserFilter_SelectedIndexChanged(object sender, EventArgs e)
        {
            if (!string.IsNullOrEmpty(ddlUserFilter.SelectedValue))
            {
                LoadUserDetails();
                GridViewTicketHistory.Visible = true;
                GridViewTicketHistory.DataBind();
            }
            else
            {
                pnlUserDetails.Visible = false;
                GridViewTicketHistory.Visible = false;
            }
        }

        private void LoadUserDetails()
        {
            try
            {
                DataView dvUser = (DataView)SqlDataSourceUserDetails.Select(DataSourceSelectArguments.Empty);
                if (dvUser != null && dvUser.Count > 0)
                {
                    lblUserName.Text = dvUser[0]["userName"].ToString();
                    lblUserEmail.Text = dvUser[0]["userEmail"].ToString();
                    lblUserPhone.Text = dvUser[0]["userPhone"]?.ToString() ?? "N/A";

                    // Count tickets for this user in last 6 months
                    DataView dvTickets = (DataView)SqlDataSourceTicketHistory.Select(DataSourceSelectArguments.Empty);
                    lblTotalTickets.Text = dvTickets != null ? dvTickets.Count.ToString() : "0";

                    pnlUserDetails.Visible = true;
                }
            }
            catch
            {
                pnlUserDetails.Visible = false;
            }
        }

        protected void btnReset_Click(object sender, EventArgs e)
        {
            ddlUserFilter.SelectedIndex = 0;
            ddlStatusFilter.SelectedIndex = 0;
            ddlMovieFilter.SelectedIndex = 0;
            pnlUserDetails.Visible = false;
            GridViewTicketHistory.DataBind();
        }
    }
}
