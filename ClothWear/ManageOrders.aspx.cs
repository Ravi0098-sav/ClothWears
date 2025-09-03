using System;
using System.Data;
using System.Data.SqlClient;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace ClothWear
{
    public partial class ManageOrders : Page
    {
        string cs = @"Data Source=(LocalDB)\MSSQLLocalDB;AttachDbFilename=C:\Users\Ravi\Documents\Clothing.mdf;Integrated Security=True;Connect Timeout=30";

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                LoadOrders();
            }
        }

        private void LoadOrders()
        {
            using (SqlConnection con = new SqlConnection(cs))
            {
                string query = @"SELECT o.OrderID, u.FullName AS UserName, o.TotalAmount, o.Status, o.OrderDate
                                 FROM Orders o
                                 INNER JOIN Users u ON o.UserID = u.UserID
                                 ORDER BY o.OrderDate DESC";

                SqlDataAdapter da = new SqlDataAdapter(query, con);
                DataTable dt = new DataTable();
                da.Fill(dt);

                GridViewOrders.DataSource = dt;
                GridViewOrders.DataBind();
            }
        }

        protected void GridViewOrders_RowCommand(object sender, GridViewCommandEventArgs e)
        {
            int orderId = Convert.ToInt32(e.CommandArgument);

            using (SqlConnection con = new SqlConnection(cs))
            {
                con.Open();
                SqlCommand cmd = new SqlCommand("", con);

                switch (e.CommandName)
                {
                    case "UpdateStatus":
                        // Example: Change status to "Updated"
                        cmd.CommandText = "UPDATE Orders SET Status='Updated' WHERE OrderID=@OrderID";
                        cmd.Parameters.AddWithValue("@OrderID", orderId);
                        cmd.ExecuteNonQuery();
                        break;

                    case "Processing":
                        cmd.CommandText = "UPDATE Orders SET Status='Processing' WHERE OrderID=@OrderID";
                        cmd.Parameters.AddWithValue("@OrderID", orderId);
                        cmd.ExecuteNonQuery();
                        break;

                    case "Confirm":
                        cmd.CommandText = "UPDATE Orders SET Status='Confirmed' WHERE OrderID=@OrderID";
                        cmd.Parameters.AddWithValue("@OrderID", orderId);
                        cmd.ExecuteNonQuery();
                        break;

                    case "DeleteOrder":
                        cmd.CommandText = "DELETE FROM Orders WHERE OrderID=@OrderID";
                        cmd.Parameters.AddWithValue("@OrderID", orderId);
                        cmd.ExecuteNonQuery();
                        break;
                }
            }

            // Refresh Grid
            LoadOrders();
        }
    }
}
