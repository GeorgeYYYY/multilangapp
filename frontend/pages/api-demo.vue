<template>
  <div class="container mx-auto px-4 py-8">
    <h1 class="text-3xl font-bold mb-8 text-center">Multi-Language Backend Demo</h1>
    
    <!-- Backend Status Cards -->
    <div class="grid md:grid-cols-2 gap-6 mb-8">
      <!-- Python Backend -->
      <div class="bg-white rounded-lg shadow-md p-6 border-l-4 border-blue-500">
        <h2 class="text-xl font-semibold mb-4 flex items-center">
          <span class="w-3 h-3 rounded-full mr-2" :class="pythonStatus ? 'bg-green-500' : 'bg-red-500'"></span>
          Python FastAPI Backend
        </h2>
        <p class="text-gray-600 mb-4">Status: {{ pythonStatus ? 'Online' : 'Offline' }}</p>
        <button 
          @click="testPythonAPI" 
          :disabled="loadingPython"
          class="bg-blue-500 hover:bg-blue-600 disabled:bg-gray-400 text-white px-4 py-2 rounded transition-colors"
        >
          {{ loadingPython ? 'Testing...' : 'Test Python API' }}
        </button>
        <div v-if="pythonResponse" class="mt-4 p-3 bg-gray-100 rounded text-sm">
          <pre>{{ JSON.stringify(pythonResponse, null, 2) }}</pre>
        </div>
      </div>

      <!-- C# Backend -->
      <div class="bg-white rounded-lg shadow-md p-6 border-l-4 border-purple-500">
        <h2 class="text-xl font-semibold mb-4 flex items-center">
          <span class="w-3 h-3 rounded-full mr-2" :class="csharpStatus ? 'bg-green-500' : 'bg-red-500'"></span>
          C# ASP.NET Core Backend
        </h2>
        <p class="text-gray-600 mb-4">Status: {{ csharpStatus ? 'Online' : 'Offline' }}</p>
        <button 
          @click="testCSharpAPI" 
          :disabled="loadingCsharp"
          class="bg-purple-500 hover:bg-purple-600 disabled:bg-gray-400 text-white px-4 py-2 rounded transition-colors"
        >
          {{ loadingCsharp ? 'Testing...' : 'Test C# API' }}
        </button>
        <div v-if="csharpResponse" class="mt-4 p-3 bg-gray-100 rounded text-sm">
          <pre>{{ JSON.stringify(csharpResponse, null, 2) }}</pre>
        </div>
      </div>
    </div>

    <!-- Items Demo -->
    <div class="bg-white rounded-lg shadow-md p-6">
      <h2 class="text-2xl font-semibold mb-6">Items Management (C# Backend)</h2>
      
      <!-- Add Item Form -->
      <div class="mb-6 p-4 bg-gray-50 rounded">
        <h3 class="text-lg font-medium mb-3">Add New Item</h3>
        <div class="grid md:grid-cols-2 gap-4">
          <input 
            v-model="newItem.name" 
            type="text" 
            placeholder="Item Name"
            class="border rounded px-3 py-2 focus:outline-none focus:ring-2 focus:ring-purple-500"
          >
          <input 
            v-model="newItem.description" 
            type="text" 
            placeholder="Description"
            class="border rounded px-3 py-2 focus:outline-none focus:ring-2 focus:ring-purple-500"
          >
        </div>
        <button 
          @click="createItem" 
          :disabled="!newItem.name || loadingItems"
          class="mt-3 bg-green-500 hover:bg-green-600 disabled:bg-gray-400 text-white px-4 py-2 rounded transition-colors"
        >
          Add Item
        </button>
      </div>

      <!-- Items List -->
      <div>
        <div class="flex justify-between items-center mb-4">
          <h3 class="text-lg font-medium">Items List</h3>
          <button 
            @click="loadItems" 
            :disabled="loadingItems"
            class="bg-blue-500 hover:bg-blue-600 disabled:bg-gray-400 text-white px-3 py-1 rounded text-sm transition-colors"
          >
            {{ loadingItems ? 'Loading...' : 'Refresh' }}
          </button>
        </div>
        
        <div v-if="items.length === 0 && !loadingItems" class="text-gray-500 text-center py-8">
          No items found. Add some items to get started!
        </div>
        
        <div v-else class="space-y-3">
          <div 
            v-for="item in items" 
            :key="item.id"
            class="border rounded p-3 flex justify-between items-start"
          >
            <div>
              <h4 class="font-medium">{{ item.name }}</h4>
              <p class="text-gray-600 text-sm">{{ item.description || 'No description' }}</p>
              <p class="text-xs text-gray-400">Created: {{ new Date(item.createdAt).toLocaleDateString() }}</p>
            </div>
            <button 
              @click="deleteItem(item.id)"
              class="text-red-500 hover:text-red-700 text-sm"
            >
              Delete
            </button>
          </div>
        </div>
      </div>
    </div>

    <!-- API Documentation Links -->
    <div class="mt-8 text-center">
      <h3 class="text-lg font-medium mb-4">API Documentation</h3>
      <div class="space-x-4">
        <a 
          href="/api/python/docs" 
          target="_blank"
          rel="noopener noreferrer"
          class="inline-block bg-blue-500 hover:bg-blue-600 text-white px-4 py-2 rounded transition-colors"
          @click.prevent="openPythonDocs"
        >
          Python FastAPI Docs
        </a>
        <a 
          href="/api/csharp/" 
          target="_blank"
          rel="noopener noreferrer"
          class="inline-block bg-purple-500 hover:bg-purple-600 text-white px-4 py-2 rounded transition-colors"
          @click.prevent="openCSharpDocs"
        >
          C# ASP.NET Docs
        </a>
      </div>
    </div>
  </div>
</template>

<script setup>
const pythonStatus = ref(false)
const csharpStatus = ref(false)
const loadingPython = ref(false)
const loadingCsharp = ref(false)
const loadingItems = ref(false)
const pythonResponse = ref(null)
const csharpResponse = ref(null)
const items = ref([])
const newItem = ref({ name: '', description: '' })

// Test Python API
const testPythonAPI = async () => {
  loadingPython.value = true
  try {
    const response = await $fetch('/api/python/health')
    pythonResponse.value = response
    pythonStatus.value = true
  } catch (error) {
    pythonResponse.value = { error: error.message }
    pythonStatus.value = false
  } finally {
    loadingPython.value = false
  }
}

// Test C# API
const testCSharpAPI = async () => {
  loadingCsharp.value = true
  try {
    const response = await $fetch('/api/csharp/api/health')
    csharpResponse.value = response
    csharpStatus.value = true
  } catch (error) {
    csharpResponse.value = { error: error.message }
    csharpStatus.value = false
  } finally {
    loadingCsharp.value = false
  }
}

// Load items from C# API
const loadItems = async () => {
  loadingItems.value = true
  try {
    const response = await $fetch('/api/csharp/api/items')
    items.value = response
  } catch (error) {
    console.error('Failed to load items:', error)
    items.value = []
  } finally {
    loadingItems.value = false
  }
}

// Create new item
const createItem = async () => {
  if (!newItem.value.name) return
  
  try {
    await $fetch('/api/csharp/api/items', {
      method: 'POST',
      body: newItem.value
    })
    newItem.value = { name: '', description: '' }
    await loadItems()
  } catch (error) {
    console.error('Failed to create item:', error)
  }
}

// Delete item
const deleteItem = async (id) => {
  try {
    await $fetch(`/api/csharp/api/items/${id}`, {
      method: 'DELETE'
    })
    await loadItems()
  } catch (error) {
    console.error('Failed to delete item:', error)
  }
}

// 打开文档页面的方法
const openPythonDocs = () => {
  window.open('/api/python/docs', '_blank', 'noopener,noreferrer')
}

const openCSharpDocs = () => {
  window.open('/api/csharp/', '_blank', 'noopener,noreferrer')
}

// Load initial data
onMounted(async () => {
  await Promise.all([
    testPythonAPI(),
    testCSharpAPI(),
    loadItems()
  ])
})
</script>
