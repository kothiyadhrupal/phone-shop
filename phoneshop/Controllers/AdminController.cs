using Microsoft.AspNetCore.Http;
using Microsoft.AspNetCore.Mvc;
using Microsoft.Data.SqlClient;
using phoneshop.Models;

namespace registration.Controllers
{
    public class AdminController : Controller
    {
        string conStr = "Data Source=(LocalDB)\\MSSQLLocalDB;Initial Catalog=mobile;Integrated Security=True;";
        [HttpGet]
        public IActionResult Login()
        {
            return View();
        }

        [HttpPost]
        public IActionResult Login(string username, string password)
        {
            if (username == "admin" && password == "1234")
            {
                HttpContext.Session.SetString("username", username);
                return RedirectToAction("Dashboard");
            }

            ViewBag.Error = "Invalid Username or Password";
            return View();
        }

        public IActionResult Dashboard()
        {
            if (HttpContext.Session.GetString("username") == null)
            {
                return RedirectToAction("Login");
            }

            ViewBag.Welcome = "Welcome : " + HttpContext.Session.GetString("username");
            return View();
        }

        public IActionResult Logout()
        {
            HttpContext.Session.Clear();
            return RedirectToAction("Login");
        }
        public IActionResult Orders()
        {
            List<Order> list = new List<Order>();

            using (SqlConnection con = new SqlConnection(conStr))
            {
                string query = "SELECT * FROM orders ORDER BY order_id DESC";

                SqlCommand cmd = new SqlCommand(query, con);
                con.Open();

                SqlDataReader dr = cmd.ExecuteReader();

                while (dr.Read())
                {
                    list.Add(new Order
                    {
                        order_id = Convert.ToInt32(dr["order_id"]),
                        name = dr["name"].ToString(),
                        phone = dr["phone"].ToString(),
                        address = dr["address"].ToString()
                    });
                }
            }

            return View(list);
        }

    }
}