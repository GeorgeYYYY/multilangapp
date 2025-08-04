using Microsoft.AspNetCore.Mvc;

namespace BackendCSharp.Controllers
{
    [ApiController]
    [Route("api/[controller]")]
    public class HealthController : ControllerBase
    {
        /// <summary>
        /// Health check endpoint
        /// </summary>
        [HttpGet]
        public IActionResult GetHealth()
        {
            return Ok(new
            {
                status = "healthy",
                service = "backend-csharp",
                timestamp = DateTime.UtcNow,
                version = "1.0.0"
            });
        }
    }
}
