namespace phoneshop.Models
{
    public class AddToCart
    {
        public int addtocart_id { get; set; }
        public int registration_id { get; set; }
        public int product_id { get; set; }
        public int a_quantity { get; set; }
        public int product_price { get; set; }

        // 🔥 ADD THIS
        public string product_image { get; set; }
    }
}