using Microsoft.AspNetCore.Mvc;
using ProductApi.Models;
using UserApi.Services;

namespace UserApi.Controllers
{
    [ApiController]
    [Route("api/[controller]")]
    public class UserController : ControllerBase
    {
        private readonly IUSERService _service;

        public UserController(IUSERService service)
        {
            _service = service;
        }

        // GET: api/user
        [HttpGet]
        public ActionResult<IEnumerable<USER>> GetAll()
        {
            return Ok(_service.GetAll());
        }

        // GET: api/user/5
        [HttpGet("{id}")]
        public ActionResult<USER> GetById(int id)
        {
            var user = _service.GetById(id);
            if (user is null) return NotFound();
            return Ok(user);
        }

        // POST: api/user
        [HttpPost]
        public ActionResult<USER> Create(USER user)
        {
            var created = _service.Create(user);
            return CreatedAtAction(nameof(GetById), new { id = created.user_id }, created);
        }

        // PUT: api/user/5
        [HttpPut("{id}")]
        public IActionResult Update(int id, USER user)
        {
            var success = _service.Update(id, user);
            if (!success) return NotFound();
            return NoContent();
        }

        // DELETE: api/user/5
        [HttpDelete("{id}")]
        public IActionResult Delete(int id)
        {
            var success = _service.Delete(id);
            if (!success) return NotFound();
            return NoContent();
        }
    }
}
