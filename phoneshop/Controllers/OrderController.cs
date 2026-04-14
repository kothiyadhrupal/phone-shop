using Microsoft.AspNetCore.Mvc;
using Microsoft.Data.SqlClient;
using phoneshop.Models;

namespace phoneshop.Controllers
{
    public class OrderController : Controller
    {
        string conStr = "Data Source=(LocalDB)\\MSSQLLocalDB;Initial Catalog=mobile;Integrated Security=True;";

        public IActionResult Index()
        {
            List<AdminPurchase> list = new List<AdminPurchase>();

            using (SqlConnection con = new SqlConnection(conStr))
            {
                string query = @"SELECT a.addtocart_id, r.registration_username, 
                                 p.product_name, p.product_image, 
                                 a.a_quantity, a.product_price
                                 FROM addtocart a
                                 JOIN registration r ON a.registration_id = r.registration_id
                                 JOIN product p ON a.product_id = p.product_id";

                SqlCommand cmd = new SqlCommand(query, con);

                con.Open();
                SqlDataReader dr = cmd.ExecuteReader();

                while (dr.Read())
                {
                    list.Add(new AdminPurchase
                    {
                        addtocart_id = Convert.ToInt32(dr["addtocart_id"]),
                        registration_username = dr["registration_username"].ToString(),
                        product_name = dr["product_name"].ToString(),
                        product_image = dr["product_image"].ToString(),
                        a_quantity = Convert.ToInt32(dr["a_quantity"]),
                        product_price = Convert.ToInt32(dr["product_price"])
                    });
                }
            }

            return View(list);
        }

        // 🔴 DELETE ORDER
        [HttpPost]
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
    }
}