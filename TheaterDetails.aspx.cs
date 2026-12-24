using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data;

namespace Kumari
{
    public partial class TheaterDetails : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                LoadStatistics();
                GridViewMovieShowtime.Visible = false;  // Hide GridView by default
            }
        }

        private void LoadStatistics()
        {
            try
            {
                DataView dvStats = (DataView)SqlDataSourceStats.Select(DataSourceSelectArguments.Empty);
                if (dvStats != null && dvStats.Count > 0)
                {
                    lblTotalCinemas.Text = dvStats[0]["totalCinemas"].ToString();
                    lblTotalHalls.Text = dvStats[0]["totalHalls"].ToString();
                    lblTotalCapacity.Text = dvStats[0]["totalCapacity"].ToString();
                }
            }
            catch
            {
                lblTotalCinemas.Text = "0";
                lblTotalHalls.Text = "0";
                lblTotalCapacity.Text = "0";
            }
        }

        protected void btnReset_Click(object sender, EventArgs e)
        {
            ddlCinemaFilter.SelectedIndex = 0;
            ddlHallFilter.SelectedIndex = 0;
            GridViewMovieShowtime.Visible = false;  // Hide GridView when reset
        }

        protected void ddlCinemaFilter_SelectedIndexChanged(object sender, EventArgs e)
        {
            if (!string.IsNullOrEmpty(ddlCinemaFilter.SelectedValue) || !string.IsNullOrEmpty(ddlHallFilter.SelectedValue))
            {
                GridViewMovieShowtime.Visible = true;  // Show when Cinema selected
                GridViewMovieShowtime.DataBind();
            }
            else
            {
                GridViewMovieShowtime.Visible = false;  // Hide if no filters selected
            }
        }

        protected void ddlHallFilter_SelectedIndexChanged(object sender, EventArgs e)
        {
            if (!string.IsNullOrEmpty(ddlCinemaFilter.SelectedValue) || !string.IsNullOrEmpty(ddlHallFilter.SelectedValue))
            {
                GridViewMovieShowtime.Visible = true;  // Show when Hall selected
                GridViewMovieShowtime.DataBind();
            }
            else
            {
                GridViewMovieShowtime.Visible = false;  // Hide if no filters selected
            }
        }
    }
}
