using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace Kumari
{
    public partial class MovieOccupancy : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {

        }

        protected void btnReset_Click(object sender, EventArgs e)
        {
            ddlMovieFilter.SelectedIndex = 0;
            GridViewOccupancy.DataBind();
        }
    }
}
