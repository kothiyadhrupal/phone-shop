using Microsoft.AspNetCore.Mvc;
using Microsoft.Data.SqlClient;
using phoneshop.Models;
using Microsoft.AspNetCore.Mvc.Rendering;

public class ProductController : Controller
{
    string conStr = "Data Source=(LocalDB)\\MSSQLLocalDB;Initial Catalog=mobile;Integrated Security=True;";

    // 🔹 LIST
    public IActionResult Index()
    {
        List<Product> list = new List<Product>();

        using (SqlConnection con = new SqlConnection(conStr))
        {
            string query = "SELECT * FROM product";
            SqlCommand cmd = new SqlCommand(query, con);

            con.Open();
            SqlDataReader dr = cmd.ExecuteReader();

            while (dr.Read())
            {
                Product p = new Product();

                p.product_id = Convert.ToInt32(dr["product_id"]);
                p.category_id = Convert.ToInt32(dr["category_id"]);
                p.product_name = dr["product_name"].ToString();
                p.product_image = dr["product_image"].ToString();
                p.product_price = Convert.ToInt32(dr["product_price"]);
                p.product_quantity = Convert.ToInt32(dr["product_quantity"]);
                p.product_description = dr["product_description"].ToString();

                list.Add(p);
            }
        }

        return View(list);
    }

    // 🔹 LOAD CATEGORY
    public void LoadCategory()
    {
        List<SelectListItem> list = new List<SelectListItem>();

        using (SqlConnection con = new SqlConnection(conStr))
        {
            string query = "SELECT category_Id, category_name FROM category";
            SqlCommand cmd = new SqlCommand(query, con);

            con.Open();
            SqlDataReader dr = cmd.ExecuteReader();

            while (dr.Read())
            {
                list.Add(new SelectListItem
                {
                    Value = dr["category_Id"].ToString(),
                    Text = dr["category_name"].ToString()
                });
            }
        }

        ViewBag.CategoryList = list;
    }

    // 🔹 CREATE GET
    public IActionResult Create()
    {
        LoadCategory();
        return View();
    }

    // 🔹 CREATE POST
    [HttpPost]
    public IActionResult Create(Product p, IFormFile file)
    {
        try
        {
            string fileName = "";

            if (file != null && file.Length > 0)
            {
                fileName = Path.GetFileName(file.FileName);

                string path = Path.Combine(Directory.GetCurrentDirectory(), "wwwroot/images", fileName);

                using (var stream = new FileStream(path, FileMode.Create))
                {
                    file.CopyTo(stream);
                }
            }

            using (SqlConnection con = new SqlConnection(conStr))
            {
                string query = "INSERT INTO product (category_id, product_name, product_image, product_price, product_quantity, product_description) VALUES (@cid,@name,@img,@price,@qty,@desc)";

                SqlCommand cmd = new SqlCommand(query, con);

                cmd.Parameters.AddWithValue("@cid", p.category_id);
                cmd.Parameters.AddWithValue("@name", p.product_name);
                cmd.Parameters.AddWithValue("@img", fileName);
                cmd.Parameters.AddWithValue("@price", p.product_price);
                cmd.Parameters.AddWithValue("@qty", p.product_quantity);
                cmd.Parameters.AddWithValue("@desc", p.product_description);

                con.Open();
                cmd.ExecuteNonQuery();
            }

            return RedirectToAction("Index");
        }
        catch (Exception ex)
        {
            LoadCategory();
            ViewBag.Error = ex.Message;
            return View(p);
        }
    }

    // 🔹 EDIT GET
    public IActionResult Edit(int id)
    {
        Product p = new Product();

        using (SqlConnection con = new SqlConnection(conStr))
        {
            con.Open();
            SqlCommand cmd = new SqlCommand("SELECT * FROM product WHERE product_id=@id", con);
            cmd.Parameters.AddWithValue("@id", id);

            SqlDataReader dr = cmd.ExecuteReader();
            if (dr.Read())
            {
                p.product_id = Convert.ToInt32(dr["product_id"]);
                p.category_id = Convert.ToInt32(dr["category_id"]);
                p.product_name = dr["product_name"].ToString();
                p.product_image = dr["product_image"].ToString();
                p.product_price = Convert.ToInt32(dr["product_price"]);
                p.product_quantity = Convert.ToInt32(dr["product_quantity"]);
                p.product_description = dr["product_description"].ToString();
            }
        }

        LoadCategory();
        return View(p);
    }

    // 🔹 EDIT POST ✅ FINAL FIX
    [HttpPost]
    public IActionResult Edit(Product p, IFormFile file)
    {
        try
        {
            string fileName = p.product_image;

            // 🔹 new image upload
            if (file != null && file.Length > 0)
            {
                fileName = Path.GetFileName(file.FileName);

                string path = Path.Combine(Directory.GetCurrentDirectory(), "wwwroot/images", fileName);

                using (var stream = new FileStream(path, FileMode.Create))
                {
                    file.CopyTo(stream);
                }
            }

            // 🔥 NULL PROTECTION (main fix)
            if (string.IsNullOrEmpty(fileName))
            {
                fileName = "";
            }

            using (SqlConnection con = new SqlConnection(conStr))
            {
                string query = @"UPDATE product 
                                 SET category_id=@cid, 
                                     product_name=@name, 
                                     product_image=@img, 
                                     product_price=@price, 
                                     product_quantity=@qty, 
                                     product_description=@desc 
                                 WHERE product_id=@id";

                SqlCommand cmd = new SqlCommand(query, con);

                cmd.Parameters.AddWithValue("@id", p.product_id);
                cmd.Parameters.AddWithValue("@cid", p.category_id);
                cmd.Parameters.AddWithValue("@name", p.product_name);
                cmd.Parameters.AddWithValue("@img", fileName); // 🔥 FIX
                cmd.Parameters.AddWithValue("@price", p.product_price);
                cmd.Parameters.AddWithValue("@qty", p.product_quantity);
                cmd.Parameters.AddWithValue("@desc", p.product_description);

                con.Open();
                cmd.ExecuteNonQuery();
            }

            return RedirectToAction("Index");
        }
        catch (Exception ex)
        {
            LoadCategory();
            ViewBag.Error = ex.Message;
            return View(p);
        }
    }
}
