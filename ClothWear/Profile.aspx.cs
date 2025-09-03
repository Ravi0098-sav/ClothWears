using System;
using System.Data.SqlClient;

namespace Clothing
{
    public partial class Profile : System.Web.UI.Page
    {
        private string connectionString = @"Data Source=(LocalDB)\MSSQLLocalDB;AttachDbFilename=C:\Users\Ravi\Documents\Clothing.mdf;Integrated Security=True;Connect Timeout=30";

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                if (Session["UserNameEmail"] == null)
                {
                    Response.Redirect("Login.aspx");
                    return;
                }

                pnlPasswordVerification.Visible = true;
                pnlProfileDetails.Visible = false;
                lblMessage.Text = "";
                lblSuccess.Text = "";
            }
        }

        protected void btnVerifyPassword_Click(object sender, EventArgs e)
        {
            string email = Session["UserNameEmail"].ToString();
            string enteredPassword = txtPasswordVerify.Text.Trim();

            if (string.IsNullOrEmpty(enteredPassword))
            {
                lblMessage.Text = "Please enter your password.";
                return;
            }

            using (SqlConnection conn = new SqlConnection(connectionString))
            {
                conn.Open();
                string query = "SELECT FullName, Email, Phone, Address FROM Users WHERE Email = @Email AND Password = @Password";

                using (SqlCommand cmd = new SqlCommand(query, conn))
                {
                    cmd.Parameters.AddWithValue("@Email", email);
                    cmd.Parameters.AddWithValue("@Password", enteredPassword);

                    using (SqlDataReader reader = cmd.ExecuteReader())
                    {
                        if (reader.Read())
                        {
                            pnlPasswordVerification.Visible = false;
                            pnlProfileDetails.Visible = true;
                            lblMessage.Text = "";
                            lblSuccess.Text = "";

                            txtFullName.Text = reader["FullName"].ToString();
                            txtEmail.Text = reader["Email"].ToString();
                            txtPhone.Text = reader["Phone"].ToString();
                            txtAddress.Text = reader["Address"].ToString();
                        }
                        else
                        {
                            lblMessage.Text = "Incorrect password. Please try again.";
                        }
                    }
                }
            }
        }

        protected void btnSave_Click(object sender, EventArgs e)
        {
            string email = txtEmail.Text.Trim(); // Email is readonly, but read from field to update profile
            string fullName = txtFullName.Text.Trim();
            string phone = txtPhone.Text.Trim();
            string address = txtAddress.Text.Trim();

            if (string.IsNullOrEmpty(fullName))
            {
                lblMessage.Text = "Full Name cannot be empty.";
                lblSuccess.Text = "";
                return;
            }

            using (SqlConnection conn = new SqlConnection(connectionString))
            {
                conn.Open();

                string query = "UPDATE Users SET FullName=@FullName, Phone=@Phone, Address=@Address WHERE Email=@Email";

                using (SqlCommand cmd = new SqlCommand(query, conn))
                {
                    cmd.Parameters.AddWithValue("@FullName", fullName);
                    cmd.Parameters.AddWithValue("@Phone", phone);
                    cmd.Parameters.AddWithValue("@Address", address);
                    cmd.Parameters.AddWithValue("@Email", email);

                    int rowsAffected = cmd.ExecuteNonQuery();

                    if (rowsAffected > 0)
                    {
                        lblSuccess.Text = "Profile updated successfully.";
                        lblMessage.Text = "";
                        // Update Session name if needed
                        Session["UserName"] = fullName;
                    }
                    else
                    {
                        lblMessage.Text = "Profile update failed.";
                        lblSuccess.Text = "";
                    }
                }
            }
        }
    }
}
