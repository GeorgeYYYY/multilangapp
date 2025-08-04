using Microsoft.EntityFrameworkCore;
using BackendCSharp.Data;
using BackendCSharp.Models;

namespace BackendCSharp.Services
{
    public class ItemService : IItemService
    {
        private readonly AppDbContext _context;

        public ItemService(AppDbContext context)
        {
            _context = context;
        }

        public async Task<IEnumerable<ItemResponse>> GetAllItemsAsync()
        {
            var items = await _context.Items.ToListAsync();
            return items.Select(item => new ItemResponse
            {
                Id = item.Id,
                Name = item.Name,
                Description = item.Description,
                CreatedAt = item.CreatedAt,
                UpdatedAt = item.UpdatedAt
            });
        }

        public async Task<ItemResponse?> GetItemByIdAsync(int id)
        {
            var item = await _context.Items.FindAsync(id);
            if (item == null) return null;

            return new ItemResponse
            {
                Id = item.Id,
                Name = item.Name,
                Description = item.Description,
                CreatedAt = item.CreatedAt,
                UpdatedAt = item.UpdatedAt
            };
        }

        public async Task<ItemResponse> CreateItemAsync(CreateItemRequest request)
        {
            var item = new Item
            {
                Name = request.Name,
                Description = request.Description,
                CreatedAt = DateTime.UtcNow,
                UpdatedAt = DateTime.UtcNow
            };

            _context.Items.Add(item);
            await _context.SaveChangesAsync();

            return new ItemResponse
            {
                Id = item.Id,
                Name = item.Name,
                Description = item.Description,
                CreatedAt = item.CreatedAt,
                UpdatedAt = item.UpdatedAt
            };
        }

        public async Task<ItemResponse?> UpdateItemAsync(int id, UpdateItemRequest request)
        {
            var item = await _context.Items.FindAsync(id);
            if (item == null) return null;

            if (!string.IsNullOrEmpty(request.Name))
                item.Name = request.Name;
            
            if (request.Description != null)
                item.Description = request.Description;
            
            item.UpdatedAt = DateTime.UtcNow;

            await _context.SaveChangesAsync();

            return new ItemResponse
            {
                Id = item.Id,
                Name = item.Name,
                Description = item.Description,
                CreatedAt = item.CreatedAt,
                UpdatedAt = item.UpdatedAt
            };
        }

        public async Task<bool> DeleteItemAsync(int id)
        {
            var item = await _context.Items.FindAsync(id);
            if (item == null) return false;

            _context.Items.Remove(item);
            await _context.SaveChangesAsync();
            return true;
        }
    }
}
