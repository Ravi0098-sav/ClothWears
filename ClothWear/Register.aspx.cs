using System;
using System.Configuration;
using System.Data.SqlClient;

namespace Clothing
{
    public partial class Register : System.Web.UI.Page
    {
        protected void btnRegister_Click(object sender, EventArgs e)
        {
            string name = txtFullName.Text.Trim();
            string email = txtEmail.Text.Trim();
            string password = txtPassword.Text.Trim();
            string phone = txtPhone.Text.Trim();
            string address = txtAddress.Text.Trim();
            string adminKey = txtAdminKey.Text.Trim();

            lblMessage.Text = "";
            litSuccessMessage.Text = "";

            if (string.IsNullOrEmpty(name) || string.IsNullOrEmpty(email) || string.IsNullOrEmpty(password))
            {
                lblMessage.Text = "Please fill all required fields.";
                return;
            }

            string role = "Customer";
            string predefinedAdminKey = "admin123";
            if (!string.IsNullOrEmpty(adminKey) && adminKey == predefinedAdminKey)
            {
                role = "Admin";
            }

            string connectionString = @"Data Source=(LocalDB)\MSSQLLocalDB;AttachDbFilename=C:\Users\Ravi\Documents\Clothing.mdf;Integrated Security=True;Connect Timeout=30";

            using (SqlConnection conn = new SqlConnection(connectionString))
            {
                conn.Open();

                using (SqlCommand checkCmd = new SqlCommand("SELECT COUNT(*) FROM Users WHERE Email=@Email", conn))
                {
                    checkCmd.Parameters.AddWithValue("@Email", email);
                    int count = (int)checkCmd.ExecuteScalar();
                    if (count > 0)
                    {
                        lblMessage.Text = "Email is already registered.";
                        return;
                    }
                }

                string query = "INSERT INTO Users (FullName, Email, Password, Phone, Address, Role) VALUES (@FullName, @Email, @Password, @Phone, @Address, @Role)";
                using (SqlCommand cmd = new SqlCommand(query, conn))
                {
                    cmd.Parameters.AddWithValue("@FullName", name);
                    cmd.Parameters.AddWithValue("@Email", email);
                    cmd.Parameters.AddWithValue("@Password", password);
                    cmd.Parameters.AddWithValue("@Phone", phone);
                    cmd.Parameters.AddWithValue("@Address", address);
                    cmd.Parameters.AddWithValue("@Role", role);
                    cmd.ExecuteNonQuery();
                }
            }

            // Set session to log user in
            Session["UserName"] = name;
            Session["Role"] = role;

            // Show success message & redirect with JS
            litSuccessMessage.Text = "<div class='message'>Registration successful! Now you can buy your favorite products.<br />Redirecting to home page...</div><script>redirectHome();</script>";

            // Disable register button to prevent resubmission
            btnRegister.Enabled = false;
        }
    }
}