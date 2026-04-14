using Microsoft.AspNetCore.Mvc;
using Microsoft.Data.SqlClient;
using phoneshop.Models;

namespace phoneshop.Controllers
{
    public class CartController : Controller
    {
        string conStr = "Data Source=(LocalDB)\\MSSQLLocalDB;Initial Catalog=mobile;Integrated Security=True;";

        // 🔹 ADD TO CART
        [HttpPost]
        public IActionResult AddToCart(int id)
        {
            var session = HttpContext.Session.GetString("user_id");

            if (session == null)
            {
                return RedirectToAction("Login", "User");
            }

            int userId = Convert.ToInt32(session);
            int price = 0;

            using (SqlConnection con = new SqlConnection(conStr))
            {
                con.Open();

                // 🔹 GET PRICE
                string q = "SELECT product_price FROM product WHERE product_id=@id";
                SqlCommand cmd1 = new SqlCommand(q, con);
                cmd1.Parameters.AddWithValue("@id", id);
                price = Convert.ToInt32(cmd1.ExecuteScalar());

                // 🔹 INSERT
                string insert = "INSERT INTO addtocart (registration_id, product_id, a_quantity, product_price) VALUES (@rid,@pid,@qty,@price)";
                SqlCommand cmd = new SqlCommand(insert, con);

                cmd.Parameters.AddWithValue("@rid", userId);
                cmd.Parameters.AddWithValue("@pid", id);
                cmd.Parameters.AddWithValue("@qty", 1);
                cmd.Parameters.AddWithValue("@price", price);

                cmd.ExecuteNonQuery();
            }

            TempData["msg"] = "Product added successfully 👍";

            return RedirectToAction("Index");
        }

        // 🔹 VIEW CART
        public IActionResult Index()
        {
            List<AddToCart> list = new List<AddToCart>();

            var session = HttpContext.Session.GetString("user_id");

            if (session == null)
            {
                return RedirectToAction("Login", "User");
            }

            int userId = Convert.ToInt32(session);

            using (SqlConnection con = new SqlConnection(conStr))
            {
                string query = @"SELECT addtocart.*, product.product_image 
                                 FROM addtocart 
                                 INNER JOIN product 
                                 ON addtocart.product_id = product.product_id
                                 WHERE addtocart.registration_id=@rid";

                SqlCommand cmd = new SqlCommand(query, con);
                cmd.Parameters.AddWithValue("@rid", userId);

                con.Open();
                SqlDataReader dr = cmd.ExecuteReader();

                while (dr.Read())
                {
                    AddToCart c = new AddToCart();

                    c.addtocart_id = Convert.ToInt32(dr["addtocart_id"]);
                    c.product_id = Convert.ToInt32(dr["product_id"]);
                    c.a_quantity = Convert.ToInt32(dr["a_quantity"]);
                    c.product_price = Convert.ToInt32(dr["product_price"]);
                    c.product_image = dr["product_image"].ToString();

                    list.Add(c);
                }
            }

            return View(list);
        }

        // 🔹 DELETE
        public IActionResult Delete(int id)
        {
            using (SqlConnection con = new SqlConnection(conStr))
            {
                string query = "DELETE FROM addtocart WHERE addtocart_id=@id";

                SqlCommand cmd = new SqlCommand(query, con);
                cmd.Parameters.AddWithValue("@id", id);

                con.Open();
                cmd.ExecuteNonQuery();
            }

            return RedirectToAction("Index");
        }
        // CHECKOUT PAGE
        public IActionResult Checkout()
        {
            List<AddToCart> list = new List<AddToCart>();

            var session = HttpContext.Session.GetString("user_id");

            if (session == null)
            {
                return RedirectToAction("Login", "User");
            }

            int userId = Convert.ToInt32(session);

            using (SqlConnection con = new SqlConnection(conStr))
            {
                string query = @"SELECT addtocart.*, product.product_image 
                         FROM addtocart 
                         INNER JOIN product 
                         ON addtocart.product_id = product.product_id
                         WHERE addtocart.registration_id=@rid";

                SqlCommand cmd = new SqlCommand(query, con);
                cmd.Parameters.AddWithValue("@rid", userId);

                con.Open();
                SqlDataReader dr = cmd.ExecuteReader();

                while (dr.Read())
                {
                    AddToCart c = new AddToCart();

                    c.addtocart_id = Convert.ToInt32(dr["addtocart_id"]);
                    c.product_id = Convert.ToInt32(dr["product_id"]);
                    c.a_quantity = Convert.ToInt32(dr["a_quantity"]);
                    c.product_price = Convert.ToInt32(dr["product_price"]);
                    c.product_image = dr["product_image"].ToString();

                    list.Add(c);
                }
            }

            return View(list);
        }
        public IActionResult ThankYou()
        {
            return View();
        }
        //[HttpPost]
        //public IActionResult ThankYou(string name, string email, string phone, string address)
        //{
        //    // 👉 Ahiya tamaru order save logic lakhvu hoy to lakhso

        //    return RedirectToAction("ThankYou");
        //}
        

        [HttpPost]
        public IActionResult PlaceOrder(string name, string email, string phone, string address)
        {
            var session = HttpContext.Session.GetString("user_id");

            if (session == null)
            {
                return RedirectToAction("Login", "User");
            }

            int userId = Convert.ToInt32(session);

            using (SqlConnection con = new SqlConnection(conStr))
            {
                con.Open();

                // 🔹 ORDER SAVE
                string query = @"INSERT INTO orders 
        (registration_id, name, email, phone, address) 
        VALUES (@rid, @name, @email, @phone, @address)";

                SqlCommand cmd = new SqlCommand(query, con);
                cmd.Parameters.AddWithValue("@rid", userId);
                cmd.Parameters.AddWithValue("@name", name);
                cmd.Parameters.AddWithValue("@email", email);
                cmd.Parameters.AddWithValue("@phone", phone);
                cmd.Parameters.AddWithValue("@address", address);

                cmd.ExecuteNonQuery();

                // 🔹 CART CLEAR
                string delete = "DELETE FROM addtocart WHERE registration_id=@rid";
                SqlCommand delCmd = new SqlCommand(delete, con);
                delCmd.Parameters.AddWithValue("@rid", userId);
                delCmd.ExecuteNonQuery();
            }

            return RedirectToAction("ThankYou");
        }
        

    }
}