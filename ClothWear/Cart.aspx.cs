using System;
using System.Data;
using System.Data.SqlClient;
using System.Web.UI;

namespace ClothWear
{
    public partial class Cart : Page
    {
        string cs = @"Data Source=(LocalDB)\MSSQLLocalDB;AttachDbFilename=C:\Users\Ravi\Documents\Clothing.mdf;Integrated Security=True;Connect Timeout=30";

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                LoadCart();
            }
        }

        private void LoadCart()
        {
            if (Session["UserId"] == null)
            {
                Response.Redirect("Login.aspx");
                return;
            }

            int userId = Convert.ToInt32(Session["UserId"]);

            using (SqlConnection con = new SqlConnection(cs))
            {
                string query = @"SELECT c.ProductId, p.ProductName, p.Price, c.Quantity, (p.Price*c.Quantity) AS Total
                                 FROM Cart c
                                 INNER JOIN Products p ON c.ProductId = p.ProductId
                                 WHERE c.UserId=@UserId";

                SqlCommand cmd = new SqlCommand(query, con);
                cmd.Parameters.AddWithValue("@UserId", userId);

                SqlDataAdapter da = new SqlDataAdapter(cmd);
                DataTable dt = new DataTable();
                da.Fill(dt);

                GridViewCart.DataSource = dt;
                GridViewCart.DataBind();

                decimal grandTotal = 0;
                foreach (DataRow row in dt.Rows)
                    grandTotal += Convert.ToDecimal(row["Total"]);

                lblGrandTotal.Text = dt.Rows.Count > 0 ? "Grand Total: ₹ " + grandTotal : "Your cart is empty!";
            }
        }

        protected void GridViewCart_RowDeleting(object sender, System.Web.UI.WebControls.GridViewDeleteEventArgs e)
        {
            if (Session["UserId"] == null) return;

            int userId = Convert.ToInt32(Session["UserId"]);
            int productId = Convert.ToInt32(GridViewCart.DataKeys[e.RowIndex].Value);

            using (SqlConnection con = new SqlConnection(cs))
            {
                string deleteQuery = "DELETE FROM Cart WHERE UserId=@UserId AND ProductId=@ProductId";
                SqlCommand cmd = new SqlCommand(deleteQuery, con);
                cmd.Parameters.AddWithValue("@UserId", userId);
                cmd.Parameters.AddWithValue("@ProductId", productId);
                con.Open();
                cmd.ExecuteNonQuery();
            }

            LoadCart();
        }

        protected void btnCheckout_Click(object sender, EventArgs e)
        {
            Response.Redirect("Orders.aspx");
        }
    }
}
