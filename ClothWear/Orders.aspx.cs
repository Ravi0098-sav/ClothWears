using System;
using System.Data;
using System.Data.SqlClient;
using System.Web.UI;

namespace ClothWear
{
    public partial class Order : Page
    {
        string cs = @"Data Source=(LocalDB)\MSSQLLocalDB;AttachDbFilename=C:\Users\Ravi\Documents\Clothing.mdf;Integrated Security=True;Connect Timeout=30";

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                if (Session["UserID"] != null)
                {
                    BindOrders();
                }
                else
                {
                    Response.Redirect("Login.aspx");
                }
            }
        }

        private void BindOrders()
        {
            if (Session["UserID"] == null) return;

            int userId = Convert.ToInt32(Session["UserID"]);

            try
            {
                using (SqlConnection con = new SqlConnection(cs))
                {
                    string query = "SELECT OrderID, OrderDate, TotalAmount, Status FROM Orders WHERE UserID = @UserID ORDER BY OrderDate DESC";
                    using (SqlCommand cmd = new SqlCommand(query, con))
                    {
                        cmd.Parameters.AddWithValue("@UserID", userId);
                        con.Open();

                        using (SqlDataAdapter da = new SqlDataAdapter(cmd))
                        {
                            DataTable dt = new DataTable();
                            da.Fill(dt);

                            if (dt.Rows.Count > 0)
                            {
                                gvOrders.Visible = true;
                                gvOrders.DataSource = dt;
                                gvOrders.DataBind();
                                lblNoOrders.Visible = false;
                            }
                            else
                            {
                                gvOrders.Visible = false;
                                lblNoOrders.Visible = true;
                                lblNoOrders.Text = "You have not placed any orders yet.";
                            }
                        }
                    }
                }
            }
            catch (Exception ex)
            {
                Response.Write("<script>alert('Error loading orders: " + ex.Message + "');</script>");
            }
        }

        protected void btnConfirmOrder_Click(object sender, EventArgs e)
        {
            if (Session["UserID"] == null)
            {
                Response.Redirect("Login.aspx");
                return;
            }

            int userId = Convert.ToInt32(Session["UserID"]);
            string address = Boxadd.Text.Trim();
            string paymentMethod = ddlPayment.SelectedValue;

            if (string.IsNullOrWhiteSpace(address))
            {
                Response.Write("<script>alert('Please fill in your address.');</script>");
                return;
            }

            if (Session["Cart"] == null || ((DataTable)Session["Cart"]).Rows.Count == 0)
            {
                Response.Write("<script>alert('Your cart is empty. Please add items before placing an order.');</script>");
                return;
            }

            DataTable cartTable = (DataTable)Session["Cart"];
            decimal totalAmount = 0;
            foreach (DataRow row in cartTable.Rows)
            {
                totalAmount += Convert.ToDecimal(row["Total"]);
            }

            SqlTransaction transaction = null;

            try
            {
                using (SqlConnection con = new SqlConnection(cs))
                {
                    con.Open();
                    transaction = con.BeginTransaction();

                    // Insert into Orders table
                    string insertOrderQuery = "INSERT INTO Orders (UserID, OrderDate, TotalAmount, Status) VALUES (@UserID, GETDATE(), @TotalAmount, @Status); SELECT SCOPE_IDENTITY();";
                    int orderId;
                    using (SqlCommand cmd = new SqlCommand(insertOrderQuery, con, transaction))
                    {
                        cmd.Parameters.AddWithValue("@UserID", userId);
                        cmd.Parameters.AddWithValue("@TotalAmount", totalAmount);
                        cmd.Parameters.AddWithValue("@Status", "Pending");
                        orderId = Convert.ToInt32(cmd.ExecuteScalar());
                    }

                    // Insert into OrderDetails
                    string insertDetailsQuery = "INSERT INTO OrderDetails (OrderID, ProductID, Quantity, Price) VALUES (@OrderID, @ProductID, @Quantity, @Price)";
                    foreach (DataRow row in cartTable.Rows)
                    {
                        using (SqlCommand cmd = new SqlCommand(insertDetailsQuery, con, transaction))
                        {
                            cmd.Parameters.AddWithValue("@OrderID", orderId);
                            cmd.Parameters.AddWithValue("@ProductID", row["ProductID"]);
                            cmd.Parameters.AddWithValue("@Quantity", row["Quantity"]);
                            cmd.Parameters.AddWithValue("@Price", row["Price"]);
                            cmd.ExecuteNonQuery();
                        }
                    }

                    transaction.Commit();
                    Session["Cart"] = null; // Clear cart
                    Response.Write("<script>alert('Order placed successfully!');</script>");
                    BindOrders(); // Refresh orders
                }
            }
            catch (Exception ex)
            {
                transaction?.Rollback();
                Response.Write("<script>alert('Error placing order: " + ex.Message + "');</script>");
            }
        }
    }
}
