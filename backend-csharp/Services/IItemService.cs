using BackendCSharp.Models;

namespace BackendCSharp.Services
{
    public interface IItemService
    {
        Task<IEnumerable<ItemResponse>> GetAllItemsAsync();
        Task<ItemResponse?> GetItemByIdAsync(int id);
        Task<ItemResponse> CreateItemAsync(CreateItemRequest request);
        Task<ItemResponse?> UpdateItemAsync(int id, UpdateItemRequest request);
        Task<bool> DeleteItemAsync(int id);
    }
}
