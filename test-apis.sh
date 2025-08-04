#!/bin/bash

echo "🧪 Testing Multi-Language Backend APIs..."
echo ""

BASE_URL="https://localhost"

echo "📝 Testing Python FastAPI Backend..."
echo "GET $BASE_URL/api/python/health"
curl -k -s "$BASE_URL/api/python/health" | jq . || echo "Python backend not responding"
echo ""

echo "📝 Testing C# ASP.NET Core Backend..."
echo "GET $BASE_URL/api/csharp/api/health"
curl -k -s "$BASE_URL/api/csharp/api/health" | jq . || echo "C# backend not responding"
echo ""

echo "📝 Testing C# Items API..."
echo "GET $BASE_URL/api/csharp/api/items"
curl -k -s "$BASE_URL/api/csharp/api/items" | jq . || echo "C# Items API not responding"
echo ""

echo "📝 Testing Python Items API (if available)..."
echo "GET $BASE_URL/api/python/items"
curl -k -s "$BASE_URL/api/python/items" | jq . || echo "Python Items API not available"
echo ""

echo "✅ API Testing Complete!"
echo ""
echo "📋 Available API Documentation:"
echo "   Python FastAPI: $BASE_URL/api/python/docs"
echo "   C# ASP.NET:     $BASE_URL/api/csharp/"
