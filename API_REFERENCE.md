# InvenTree API Reference for Flutter App

## Base URL
```
http://127.0.0.1:8000/api
```

## Authentication
Use HTTP Basic Auth:
- Username: `admin`
- Password: `admin@123`

## Key Endpoints for Dashboard

### 1. **Parts Management**
```
GET /api/part/                    # List all parts
GET /api/part/{id}/               # Get part details
POST /api/part/                   # Create part
PUT /api/part/{id}/               # Update part
DELETE /api/part/{id}/            # Delete part

GET /api/part/category/           # List part categories
GET /api/part/parameter/          # List parameters
```

### 2. **Stock Management**
```
GET /api/stock/                   # List stock items
GET /api/stock/{id}/              # Get stock item details
POST /api/stock/                  # Create stock item
PUT /api/stock/{id}/              # Update stock item
DELETE /api/stock/{id}/           # Delete stock item

GET /api/stock/location/          # List stock locations
GET /api/stock/tracking/          # Stock tracking history
```

### 3. **Orders**
```
GET /api/order/purchase/          # List purchase orders
GET /api/order/sales/             # List sales orders
GET /api/order/build/             # List build orders
```

### 4. **Companies (Suppliers/Customers)**
```
GET /api/company/                 # List companies
GET /api/company/{id}/            # Get company details
```

### 5. **System Info**
```
GET /api/                         # API root info
GET /api/plugins/                 # Plugins list
```

## Response Format
All endpoints return JSON. Example:
```json
[
  {
    "pk": 1,
    "name": "Item Name",
    "description": "Item description",
    "url": "/api/part/1/",
    ...
  }
]
```

## Error Handling
```json
{
  "detail": "Not found.",
  "status_code": 404
}
```

## Sample Flutter API Calls

### Get Parts
```dart
final response = await http.get(
  Uri.parse('http://127.0.0.1:8000/api/part/'),
  headers: {
    'Authorization': 'Basic ${base64.encode(utf8.encode('admin:admin@123'))}',
    'Content-Type': 'application/json',
  },
);
```

### Get Stock Items
```dart
final response = await http.get(
  Uri.parse('http://127.0.0.1:8000/api/stock/'),
  headers: {
    'Authorization': 'Basic ${base64.encode(utf8.encode('admin:admin@123'))}',
    'Content-Type': 'application/json',
  },
);
```
