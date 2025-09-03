using System;
using System.Data.SqlClient;
using System.IO;

namespace ClothWear
{
    public partial class AddProduct : System.Web.UI.Page
    {
        string cs = @"Data Source=(LocalDB)\MSSQLLocalDB;AttachDbFilename=C:\Users\Ravi\Documents\Clothing.mdf;Integrated Security=True;Connect Timeout=30";

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                LoadCategories();
            }
        }

        private void LoadCategories()
        {
            using (SqlConnection con = new SqlConnection(cs))
            {
                string query = "SELECT CategoryID, CategoryName FROM Categories";
                SqlCommand cmd = new SqlCommand(query, con);
                con.Open();
                SqlDataReader rdr = cmd.ExecuteReader();
                ddlCategory.DataSource = rdr;
                ddlCategory.DataTextField = "CategoryName";
                ddlCategory.DataValueField = "CategoryID";
                ddlCategory.DataBind();
            }
            ddlCategory.Items.Insert(0, new System.Web.UI.WebControls.ListItem("--Select Category--", ""));
        }

        protected void btnAdd_Click(object sender, EventArgs e)
        {
            if (string.IsNullOrEmpty(ddlCategory.SelectedValue))
            {
                Response.Write("<script>alert('Please select a category');</script>");
                return;
            }

            if (!fuImage.HasFile)
            {
                Response.Write("<script>alert('Please upload an image');</script>");
                return;
            }

            string fileName = Path.GetFileName(fuImage.FileName);
            string savePath = Server.MapPath("~/ProductImage/" + fileName);
            fuImage.SaveAs(savePath);

            using (SqlConnection con = new SqlConnection(cs))
            {
                string query = @"INSERT INTO Products 
                                (CategoryID, ProductName, Description, Price, StockQuantity, ImageURL, CreatedAt) 
                                VALUES (@CategoryID, @ProductName, @Description, @Price, @StockQuantity, @ImageURL, @CreatedAt)";

                SqlCommand cmd = new SqlCommand(query, con);
                cmd.Parameters.AddWithValue("@CategoryID", ddlCategory.SelectedValue);
                cmd.Parameters.AddWithValue("@ProductName", txtName.Text.Trim());
                cmd.Parameters.AddWithValue("@Description", txtDescription.Text.Trim());
                cmd.Parameters.AddWithValue("@Price", decimal.Parse(txtPrice.Text.Trim()));
                cmd.Parameters.AddWithValue("@StockQuantity", int.Parse(txtStock.Text.Trim()));
                cmd.Parameters.AddWithValue("@ImageURL", "ProductImage/" + fileName);
                cmd.Parameters.AddWithValue("@CreatedAt", DateTime.Now);

                con.Open();
                cmd.ExecuteNonQuery();
            }

            Response.Redirect("ManageProducts.aspx");
        }
    }
}
