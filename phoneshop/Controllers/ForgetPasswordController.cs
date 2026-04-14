using Microsoft.AspNetCore.Mvc;
using Microsoft.Data.SqlClient;

namespace phoneshop.Controllers
{
    public class ForgetPasswordController : Controller
    {
        string conStr = "Data Source=(LocalDB)\\MSSQLLocalDB;Initial Catalog=mobile;Integrated Security=True;";

        // 🔷 STEP 1 (USERNAME)
        public IActionResult Step1()
        {
            return View();
        }

        [HttpPost]
        public IActionResult Step1(string username)
        {
            using (SqlConnection con = new SqlConnection(conStr))
            {
                string query = "SELECT registration_id FROM registration WHERE registration_username=@u";
                SqlCommand cmd = new SqlCommand(query, con);
                cmd.Parameters.AddWithValue("@u", username);

                con.Open();
                var id = cmd.ExecuteScalar();

                if (id != null)
                {
                    return RedirectToAction("Step2", new { registration_id = id });
                }
                else
                {
                    ViewBag.msg = "❌ Invalid Username";
                }
            }

            return View();
        }

        // 🔷 STEP 2 (SECURITY QUESTION)
        public IActionResult Step2(int registration_id)
        {
            using (SqlConnection con = new SqlConnection(conStr))
            {
                string query = "SELECT registration_securityquestion FROM registration WHERE registration_id=@id";
                SqlCommand cmd = new SqlCommand(query, con);
                cmd.Parameters.AddWithValue("@id", registration_id);

                con.Open();
                var question = cmd.ExecuteScalar();

                if (question != null)
                {
                    ViewBag.question = question.ToString();
                    ViewBag.id = registration_id;
                    return View();
                }
            }

            return RedirectToAction("Step1");
        }

        [HttpPost]
        public IActionResult Step2(int registration_id, string answer)
        {
            using (SqlConnection con = new SqlConnection(conStr))
            {
                string query = "SELECT registration_answer FROM registration WHERE registration_id=@id";
                SqlCommand cmd = new SqlCommand(query, con);
                cmd.Parameters.AddWithValue("@id", registration_id);

                con.Open();
                var dbAnswer = cmd.ExecuteScalar();

                if (dbAnswer != null && answer == dbAnswer.ToString())
                {
                    return RedirectToAction("Step3", new { registration_id = registration_id });
                }
                else
                {
                    ViewBag.msg = "❌ Invalid Answer";
                }
            }

            ViewBag.id = registration_id;
            return View();
        }

        // 🔷 STEP 3 (RESET PASSWORD)
        public IActionResult Step3(int registration_id)
        {
            ViewBag.id = registration_id;
            return View();
        }

        [HttpPost]
        public IActionResult Step3(int registration_id, string newPassword, string confirmPassword)
        {
            if (newPassword != confirmPassword)
            {
                ViewBag.msg = "❌ Password not match";
                ViewBag.id = registration_id;
                return View();
            }

            using (SqlConnection con = new SqlConnection(conStr))
            {
                string query = "UPDATE registration SET registration_password=@p WHERE registration_id=@id";
                SqlCommand cmd = new SqlCommand(query, con);
                cmd.Parameters.AddWithValue("@p", newPassword);
                cmd.Parameters.AddWithValue("@id", registration_id);

                con.Open();
                cmd.ExecuteNonQuery();
            }

            return RedirectToAction("Login", "Account"); // login page
        }
    }
}