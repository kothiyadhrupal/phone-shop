using Microsoft.AspNetCore.Mvc;
using phoneshop.Models;
using Microsoft.Data.SqlClient;

namespace phoneshop.Controllers
{
    public class CategoryController : Controller
    {
        string conStr = "Data Source=(LocalDB)\\MSSQLLocalDB;Initial Catalog=mobile;Integrated Security=True;";

        // 🔹 LIST
        public IActionResult Index()
        {
            List<Category> list = new List<Category>();

            using (SqlConnection con = new SqlConnection(conStr))
            {
                con.Open();
                SqlCommand cmd = new SqlCommand("SELECT * FROM category", con);
                SqlDataReader dr = cmd.ExecuteReader();

                while (dr.Read())
                {
                    list.Add(new Category
                    {
                        category_Id = Convert.ToInt32(dr["category_Id"]),
                        category_name = dr["category_name"].ToString()
                    });
                }
            }

            return View(list);
        }

        // 🔹 CREATE GET
        public IActionResult Create()
        {
            return View();
        }

        // 🔹 CREATE POST
        [HttpPost]
        public IActionResult Create(Category model)
        {
            using (SqlConnection con = new SqlConnection(conStr))
            {
                con.Open();

                SqlCommand cmd = new SqlCommand(
                    "INSERT INTO category(category_name) VALUES(@name)", con);

                cmd.Parameters.AddWithValue("@name", model.category_name);

                cmd.ExecuteNonQuery();
            }

            return RedirectToAction("Index");
        }

        // 🔹 EDIT GET ✅ FIXED
        public IActionResult Edit(int id)
        {
            Category c = new Category();

            using (SqlConnection con = new SqlConnection(conStr))
            {
                con.Open();

                SqlCommand cmd = new SqlCommand(
                    "SELECT * FROM category WHERE category_Id=@id", con);

                cmd.Parameters.AddWithValue("@id", id);

                SqlDataReader dr = cmd.ExecuteReader();

                if (dr.Read())
                {
                    c.category_Id = Convert.ToInt32(dr["category_Id"]);
                    c.category_name = dr["category_name"].ToString();
                }
                else
                {
                    return Content("❌ Data not found");
                }
            }

            return View(c);
        }

        // 🔹 EDIT POST (UPDATE)
        
        [HttpPost]
        public IActionResult Edit(Category cat)
        {
            using (SqlConnection con = new SqlConnection(conStr))
            {
                string query = "UPDATE category SET category_name=@name WHERE category_Id=@id";

                SqlCommand cmd = new SqlCommand(query, con);
                cmd.Parameters.AddWithValue("@name", cat.category_name);
                cmd.Parameters.AddWithValue("@id", cat.category_Id);

                con.Open();
                cmd.ExecuteNonQuery();
            }

            return RedirectToAction("Index");
        }

        public IActionResult Delete(int id)
        {
            using (SqlConnection con = new SqlConnection(conStr))
            {
                con.Open();

                SqlCommand cmd = new SqlCommand(
                    "DELETE FROM category WHERE category_Id=@id", con);

                cmd.Parameters.AddWithValue("@id", id);

                cmd.ExecuteNonQuery();
            }

            return RedirectToAction("Index");
        }
    }
}