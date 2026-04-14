using Microsoft.AspNetCore.Mvc;

namespace phoneshop.Controllers
{
    public class HomeController_cs : Controller
    {
        public IActionResult Index()
        {
            return View();
        }
    }
}
