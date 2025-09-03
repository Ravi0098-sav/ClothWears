using System;
using System.Data.SqlClient;
using System.Web.UI.WebControls;

namespace ClothWear
{
    public partial class Home : System.Web.UI.Page
    {
        string cs = @"Data Source=(LocalDB)\MSSQLLocalDB;AttachDbFilename=C:\Users\Ravi\Documents\Clothing.mdf;Integrated Security=True;Connect Timeout=30";

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                LoadProducts();
            }
        }

        // Load products, optional search keyword
        private void LoadProducts(string keyword = "")
        {
            using (SqlConnection con = new SqlConnection(cs))
            {
                string query = "SELECT ProductID, ProductName, Description, Price, ImageUrl FROM Products";

                if (!string.IsNullOrEmpty(keyword))
                    query += " WHERE ProductName LIKE @Keyword OR Description LIKE @Keyword";

                SqlCommand cmd = new SqlCommand(query, con);
                if (!string.IsNullOrEmpty(keyword))
                    cmd.Parameters.AddWithValue("@Keyword", "%" + keyword + "%");

                con.Open();
                rptProducts.DataSource = cmd.ExecuteReader();
                rptProducts.DataBind();
            }
        }

        // Add to Cart
        protected void btnAddToCart_Click(object sender, EventArgs e)
        {
            if (Session["UserId"] == null)
            {
                Response.Redirect("Login.aspx");
                return;
            }

            int userId = Convert.ToInt32(Session["UserId"]);
            int productId = Convert.ToInt32((sender as Button).CommandArgument);

            using (SqlConnection con = new SqlConnection(cs))
            {
                con.Open();

                string checkQuery = "SELECT COUNT(*) FROM Cart WHERE UserId=@UserId AND ProductId=@ProductId";
                SqlCommand checkCmd = new SqlCommand(checkQuery, con);
                checkCmd.Parameters.AddWithValue("@UserId", userId);
                checkCmd.Parameters.AddWithValue("@ProductId", productId);

                int exists = (int)checkCmd.ExecuteScalar();

                if (exists > 0)
                {
                    string updateQuery = "UPDATE Cart SET Quantity = Quantity + 1 WHERE UserId=@UserId AND ProductId=@ProductId";
                    SqlCommand updateCmd = new SqlCommand(updateQuery, con);
                    updateCmd.Parameters.AddWithValue("@UserId", userId);
                    updateCmd.Parameters.AddWithValue("@ProductId", productId);
                    updateCmd.ExecuteNonQuery();
                }
                else
                {
                    string insertQuery = "INSERT INTO Cart (UserId, ProductId, Quantity) VALUES (@UserId, @ProductId, 1)";
                    SqlCommand insertCmd = new SqlCommand(insertQuery, con);
                    insertCmd.Parameters.AddWithValue("@UserId", userId);
                    insertCmd.Parameters.AddWithValue("@ProductId", productId);
                    insertCmd.ExecuteNonQuery();
                }
            }

            Response.Redirect("Cart.aspx");
        }

        // Buy Now
        protected void btnBuyNow_Click(object sender, EventArgs e)
        {
            btnAddToCart_Click(sender, e);
            Response.Redirect("Cart.aspx");
        }

        //// Navbar Search
        //protected void btnNavbarSearch_Click(object sender, EventArgs e)
        //{
        //    string keyword = ((TextBox)Master.FindControl("txtNavbarSearch")).Text.Trim();
        //    LoadProducts(keyword);
        //}
    }
}
