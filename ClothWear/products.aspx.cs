using System;
using System.Data;
using System.Data.SqlClient;
using System.Web.UI.WebControls;

namespace ClothWear
{
    public partial class Products : System.Web.UI.Page
    {
        string cs = @"Data Source=(LocalDB)\MSSQLLocalDB;AttachDbFilename=C:\Users\Ravi\Documents\Clothing.mdf;Integrated Security=True;Connect Timeout=30";

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                LoadProducts();
            }
        }

        private void LoadProducts()
        {
            using (SqlConnection con = new SqlConnection(cs))
            {
                string query = "SELECT ProductID, ProductName, Description, Price, ImageUrl FROM Products";
                SqlCommand cmd = new SqlCommand(query, con);
                con.Open();

                SqlDataAdapter da = new SqlDataAdapter(cmd);
                DataTable dt = new DataTable();
                da.Fill(dt);

                rptProducts.DataSource = dt;
                rptProducts.DataBind();
            }
        }

        protected void rptProducts_ItemCommand(object source, RepeaterCommandEventArgs e)
        {
            if (e.CommandName == "AddToCart")
            {
                if (Session["UserId"] == null)
                {
                    Response.Redirect("Login.aspx");
                    return;
                }

                int productId = Convert.ToInt32(e.CommandArgument);
                int userId = Convert.ToInt32(Session["UserId"]);

                using (SqlConnection con = new SqlConnection(cs))
                {
                    con.Open();

                    string checkQuery = "SELECT COUNT(*) FROM Cart WHERE UserId=@UserId AND ProductId=@ProductId";
                    SqlCommand cmdCheck = new SqlCommand(checkQuery, con);
                    cmdCheck.Parameters.AddWithValue("@UserId", userId);
                    cmdCheck.Parameters.AddWithValue("@ProductId", productId);

                    int count = (int)cmdCheck.ExecuteScalar();

                    if (count > 0)
                    {
                        string updateQuery = "UPDATE Cart SET Quantity = Quantity + 1 WHERE UserId=@UserId AND ProductId=@ProductId";
                        SqlCommand cmdUpdate = new SqlCommand(updateQuery, con);
                        cmdUpdate.Parameters.AddWithValue("@UserId", userId);
                        cmdUpdate.Parameters.AddWithValue("@ProductId", productId);
                        cmdUpdate.ExecuteNonQuery();
                    }
                    else
                    {
                        string insertQuery = "INSERT INTO Cart (UserId, ProductId, Quantity) VALUES (@UserId, @ProductId, 1)";
                        SqlCommand cmdInsert = new SqlCommand(insertQuery, con);
                        cmdInsert.Parameters.AddWithValue("@UserId", userId);
                        cmdInsert.Parameters.AddWithValue("@ProductId", productId);
                        cmdInsert.ExecuteNonQuery();
                    }
                }

                Response.Redirect("Cart.aspx");
            }
        }
    }
}
