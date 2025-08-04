using Microsoft.AspNetCore.Mvc;
using BackendCSharp.Models;
using BackendCSharp.Services;

namespace BackendCSharp.Controllers
{
    [ApiController]
    [Route("api/[controller]")]
    public class ItemsController : ControllerBase
    {
        private readonly IItemService _itemService;

        public ItemsController(IItemService itemService)
        {
            _itemService = itemService;
        }

        /// <summary>
        /// Get all items
        /// </summary>
        [HttpGet]
        public async Task<ActionResult<IEnumerable<ItemResponse>>> GetItems()
        {
            var items = await _itemService.GetAllItemsAsync();
            return Ok(items);
        }

        /// <summary>
        /// Get a specific item by ID
        /// </summary>
        [HttpGet("{id}")]
        public async Task<ActionResult<ItemResponse>> GetItem(int id)
        {
            var item = await _itemService.GetItemByIdAsync(id);
            if (item == null)
            {
                return NotFound(new { message = $"Item with ID {id} not found" });
            }
            return Ok(item);
        }

        /// <summary>
        /// Create a new item
        /// </summary>
        [HttpPost]
        public async Task<ActionResult<ItemResponse>> CreateItem(CreateItemRequest request)
        {
            if (!ModelState.IsValid)
            {
                return BadRequest(ModelState);
            }

            var item = await _itemService.CreateItemAsync(request);
            return CreatedAtAction(nameof(GetItem), new { id = item.Id }, item);
        }

        /// <summary>
        /// Update an existing item
        /// </summary>
        [HttpPut("{id}")]
        public async Task<ActionResult<ItemResponse>> UpdateItem(int id, UpdateItemRequest request)
        {
            var item = await _itemService.UpdateItemAsync(id, request);
            if (item == null)
            {
                return NotFound(new { message = $"Item with ID {id} not found" });
            }
            return Ok(item);
        }

        /// <summary>
        /// Delete an item
        /// </summary>
        [HttpDelete("{id}")]
        public async Task<IActionResult> DeleteItem(int id)
        {
            var success = await _itemService.DeleteItemAsync(id);
            if (!success)
            {
                return NotFound(new { message = $"Item with ID {id} not found" });
            }
            return NoContent();
        }
    }
}
