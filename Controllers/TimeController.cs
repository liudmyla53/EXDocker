using Microsoft.AspNetCore.Http;
using Microsoft.AspNetCore.Mvc;

namespace ExDocker.Controllers
{
    [Route("api/[controller]")]
    [ApiController]
    public class TimeController : ControllerBase
    {
        private readonly ILogger<TimeController> _logger;

        public TimeController(ILogger<TimeController> logger)
        {
            _logger = logger;
        }
        [HttpGet]
        public IActionResult GetTime()
        {
            return Ok(new { CurrentTime = DateTime.Now.ToLongTimeString() });
        }
    }

       
    }


