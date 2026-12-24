using System;
using System.Collections.Generic;
using System.Data;
using System.Web.Script.Serialization;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace Kumari
{
    public partial class Default : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                LoadDashboardStatistics();
                LoadChartData();
            }
        }

        private void LoadDashboardStatistics()
        {
            try
            {
                // Load Total Users
                DataView dvUsers = (DataView)SqlDataSourceTotalUsers.Select(DataSourceSelectArguments.Empty);
                if (dvUsers != null && dvUsers.Count > 0)
                {
                    lblTotalUsers.Text = dvUsers[0]["totalUsers"].ToString();
                }
                else
                {
                    lblTotalUsers.Text = "0";
                }

                // Load Total Movies
                DataView dvMovies = (DataView)SqlDataSourceTotalMovies.Select(DataSourceSelectArguments.Empty);
                if (dvMovies != null && dvMovies.Count > 0)
                {
                    lblTotalMovies.Text = dvMovies[0]["totalMovies"].ToString();
                }
                else
                {
                    lblTotalMovies.Text = "0";
                }

                // Load Total Revenue
                DataView dvRevenue = (DataView)SqlDataSourceTotalRevenue.Select(DataSourceSelectArguments.Empty);
                if (dvRevenue != null && dvRevenue.Count > 0)
                {
                    object revenueObj = dvRevenue[0]["totalRevenue"];
                    if (revenueObj != null && revenueObj != DBNull.Value)
                    {
                        decimal revenue = Convert.ToDecimal(revenueObj);
                        lblTotalRevenue.Text = revenue.ToString("N2");
                    }
                    else
                    {
                        lblTotalRevenue.Text = "0.00";
                    }
                }
                else
                {
                    lblTotalRevenue.Text = "0.00";
                }

                // Load Total Halls
                DataView dvHalls = (DataView)SqlDataSourceTotalHalls.Select(DataSourceSelectArguments.Empty);
                if (dvHalls != null && dvHalls.Count > 0)
                {
                    lblTotalHalls.Text = dvHalls[0]["totalHalls"].ToString();
                }
                else
                {
                    lblTotalHalls.Text = "0";
                }
            }
            catch (Exception ex)
            {
                lblTotalUsers.Text = "Error";
                lblTotalMovies.Text = "Error";
                lblTotalRevenue.Text = "Error";
                lblTotalHalls.Text = "Error";

                System.Diagnostics.Debug.WriteLine("Dashboard Error: " + ex.Message);
                System.Diagnostics.Debug.WriteLine("Stack Trace: " + ex.StackTrace);
            }
        }

        private void LoadChartData()
        {
            try
            {
                LoadChartFromDataSource(SqlDataSourceTopMovies, "movieTitle", "ticketCount",
                    hfTicketsMovieLabels, hfTicketsMovieValues);

                LoadChartFromDataSource(SqlDataSourceGenres, "movieGenre", "genreCount",
                    hfGenreLabels, hfGenreValues);

                LoadChartFromDataSource(SqlDataSourceRevenueByMovie, "movieTitle", "totalRevenue",
                    hfRevenueMovieLabels, hfRevenueMovieValues);

                LoadChartFromDataSource(SqlDataSourceShowsByCinema, "cinemaName", "showCount",
                    hfShowsCinemaLabels, hfShowsCinemaValues);
            }
            catch (Exception ex)
            {
                System.Diagnostics.Debug.WriteLine("Chart Load Error: " + ex.Message);
                System.Diagnostics.Debug.WriteLine("Stack Trace: " + ex.StackTrace);
            }
        }

        private void LoadChartFromDataSource(
            SqlDataSource sqlDataSource,
            string labelField,
            string valueField,
            HiddenField labelHiddenField,
            HiddenField valueHiddenField)
        {
            DataView dv = (DataView)sqlDataSource.Select(DataSourceSelectArguments.Empty);

            List<string> labels = new List<string>();
            List<decimal> values = new List<decimal>();

            if (dv != null && dv.Count > 0)
            {
                foreach (DataRowView row in dv)
                {
                    labels.Add(row[labelField].ToString());

                    object valueObj = row[valueField];
                    decimal value = 0;

                    if (valueObj != null && valueObj != DBNull.Value)
                    {
                        decimal.TryParse(valueObj.ToString(), out value);
                    }

                    values.Add(value);
                }
            }

            JavaScriptSerializer serializer = new JavaScriptSerializer();
            labelHiddenField.Value = serializer.Serialize(labels);
            valueHiddenField.Value = serializer.Serialize(values);
        }
    }
}