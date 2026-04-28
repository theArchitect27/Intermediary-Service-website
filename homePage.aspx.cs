using System;
using System.Net.Mail;
using System.Web.UI;

namespace Stemela
{
    public partial class homePage : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                // Initialize form and clear messages
                lblMessage.Text = "";
                lblMessage.CssClass = "";

                // Set current year in footer
                Page.ClientScript.RegisterStartupScript(this.GetType(), "SetYear",
                    "document.getElementById('currentYear').textContent = new Date().getFullYear();", true);
            }
        }

        protected void btnSubmitMessage_Click(object sender, EventArgs e)
        {
            if (Page.IsValid)
            {
                try
                {
                    // Get form data
                    string name = txtName.Text.Trim();
                    string email = txtEmail.Text.Trim();
                    string phone = txtPhone.Text.Trim();
                    string serviceType = ddlServiceType.SelectedValue;
                    string message = txtMessage.Text.Trim();

                    // Process form data here (you can add your business logic)
                    // For example, save to database, send email, etc.

                    // Example: Send email notification
                    SendEmailNotification(name, email, phone, serviceType, message);

                    // Display success message
                    lblMessage.Text = "Thank you for your message! We will contact you within 24 hours.";
                    lblMessage.CssClass = "message-success";

                    // Clear form
                    ClearForm();
                }
                catch (Exception ex)
                {
                    // Log error (you can add logging here)
                    System.Diagnostics.Debug.WriteLine($"Error sending message: {ex.Message}");

                    // Display error message
                    lblMessage.Text = "An error occurred while sending your message. Please try again or call us directly.";
                    lblMessage.CssClass = "message-error";
                }
            }
        }

        private void SendEmailNotification(string name, string email, string phone, string serviceType, string message)
        {
            // Configure your email settings here
            string toEmail = "Odwastemela94@gmail.com"; // Your company email
            string subject = $"New Contact Form Submission - {serviceType}";

            string body = $@"
                <h3>New Contact Form Submission</h3>
                <p><strong>Name:</strong> {name}</p>
                <p><strong>Email:</strong> {email}</p>
                <p><strong>Phone:</strong> {phone}</p>
                <p><strong>Service Required:</strong> {serviceType}</p>
                <p><strong>Message:</strong></p>
                <p>{message}</p>
                <br>
                <p>This message was sent from the Stemela Taxi website contact form.</p>
            ";

            // Uncomment and configure your email settings
            /*
            using (MailMessage mail = new MailMessage())
            {
                mail.From = new MailAddress("your-email@gmail.com");
                mail.To.Add(toEmail);
                mail.Subject = subject;
                mail.Body = body;
                mail.IsBodyHtml = true;
                
                using (SmtpClient smtp = new SmtpClient("smtp.gmail.com", 587))
                {
                    smtp.Credentials = new System.Net.NetworkCredential("your-email@gmail.com", "your-password");
                    smtp.EnableSsl = true;
                    smtp.Send(mail);
                }
            }
            */

            // For now, just log that email would be sent
            System.Diagnostics.Debug.WriteLine($"Email would be sent to: {toEmail}");
            System.Diagnostics.Debug.WriteLine($"Subject: {subject}");
        }

        private void ClearForm()
        {
            txtName.Text = "";
            txtEmail.Text = "";
            txtPhone.Text = "";
            txtMessage.Text = "";
            ddlServiceType.SelectedIndex = 0;
        }

       

       
    }
}