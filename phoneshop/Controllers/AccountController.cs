using Microsoft.AspNetCore.Mvc;
using Microsoft.Data.SqlClient;
using phoneshop.Models;

namespace phoneshop.Controllers
{
    public class AccountController : Controller
    {
        string conStr = "Data Source=(LocalDB)\\MSSQLLocalDB;Initial Catalog=mobile;Integrated Security=True;";

        // 🔷 LOGIN PAGE
        public IActionResult Login()
        {
            return View();
        }

        // 🔷 LOGIN POST
        [HttpPost]
        public IActionResult Login(string username, string password)
        {
            using (SqlConnection con = new SqlConnection(conStr))
            {
                string query = "SELECT * FROM registration WHERE registration_username=@u AND registration_password=@p";
                SqlCommand cmd = new SqlCommand(query, con);

                cmd.Parameters.AddWithValue("@u", username);
                cmd.Parameters.AddWithValue("@p", password);

                con.Open();
                SqlDataReader dr = cmd.ExecuteReader();

                if (dr.Read())
                {
                    // ✅ SESSION
                    HttpContext.Session.SetString("user_id", dr["registration_id"].ToString());

                    return RedirectToAction("Index", "Home");
                }
                else
                {
                    ViewBag.msg = "❌ Invalid Username or Password";
                }
            }

            return View();
        }

        // 🔷 LOGOUT
        public IActionResult Logout()
        {
            HttpContext.Session.Clear();
            return RedirectToAction("Login");
        }
    }
}