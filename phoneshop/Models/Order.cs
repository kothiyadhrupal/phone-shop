namespace phoneshop.Models
{
    public class Order
    {
        public int order_id { get; set; }
        public int registration_id { get; set; }
        public string name { get; set; }
        public string email { get; set; }
        public string phone { get; set; }
        public string address { get; set; }
    }
}
