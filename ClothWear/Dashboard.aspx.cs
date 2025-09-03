using System;
using System.Data.SqlClient;
using System.Configuration;

namespace ClothWear
{
    public partial class AdminDashboard : System.Web.UI.Page
    {
        string cs = ConfigurationManager.ConnectionStrings["MyDbConnection"].ConnectionString;

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                LoadDashboardCounts();
            }
        }

        private void LoadDashboardCounts()
        {
            using (SqlConnection con = new SqlConnection(cs))
            {
                con.Open();

                // Total Products
                SqlCommand cmdProducts = new SqlCommand("SELECT COUNT(*) FROM Products", con);
                int totalProducts = (int)cmdProducts.ExecuteScalar();
                lblProducts.Text = totalProducts.ToString();

                // Total Orders
                SqlCommand cmdOrders = new SqlCommand("SELECT COUNT(*) FROM Orders", con);
                int totalOrders = (int)cmdOrders.ExecuteScalar();
                lblOrders.Text = totalOrders.ToString();

                // Total Users
                SqlCommand cmdUsers = new SqlCommand("SELECT COUNT(*) FROM Users", con);
                int totalUsers = (int)cmdUsers.ExecuteScalar();
                lblUsers.Text = totalUsers.ToString();
            }
        }
    }
}
