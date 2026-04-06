# InvenTree Flutter Dashboard - Setup & Testing Guide

## 🎯 Quick Start

### Step 1: Verify InvenTree Backend is Running

```bash
# Check if server is running on port 8000
curl http://127.0.0.1:8000/api/ | python3 -m json.tool | head -10
```

Expected output should show InvenTree API info.

**If not running, start it:**
```bash
cd /home/kali/InvenTree/src/backend/InvenTree
source ../../../env/bin/activate
python manage.py runserver 127.0.0.1:8000
```

### Step 2: Prepare Flutter Environment

```bash
# Verify Flutter installation
flutter --version
flutter doctor

# Expected: Flutter 3.41.1, Dart 3.11.0+
```

### Step 3: Setup Flutter App

```bash
# Navigate to app
cd /home/kali/InvenTree/flutter_app
# or
cd /tmp/inventree_app

# Get dependencies
flutter pub get

# Run on Windows
flutter run -d windows
```

## ✅ Testing Checklist

### 🏠 Dashboard Screen
- [ ] App launches successfully
- [ ] Bottom navigation bar visible with 5 tabs
- [ ] Dashboard shows 4 stat cards:
  - Total Parts (blue)
  - Stock Items (green)
  - Purchase Orders (orange)
  - Sales Orders (purple)
- [ ] Recent Purchase Orders list displays
- [ ] Floating action button (refresh) works
- [ ] Stats update when refreshed
- [ ] No crashes or errors in console

**Test Data:**
- Visit dashboard → should see "0 items" as fresh setup
- Click refresh → should maintain state or show updated data

### 📦 Parts Screen
- [ ] Tab switches to Parts
- [ ] Search bar visible at top
- [ ] Empty state message shows (if no parts)
- [ ] Floating "+" button visible
- [ ] Click FAB → "Add Part" dialog opens
  - [ ] Name field present
  - [ ] Description field present
  - [ ] Add/Cancel buttons work
- [ ] After adding part, it appears in list
- [ ] Search filters parts correctly
- [ ] Expand part card shows details
- [ ] No crashes

**Test Scenario:**
1. Click "+" → Add "Resistor 1K Ohm"
2. Add "Capacitor 10uF"
3. Search for "resistor" → should filter correctly
4. Expand card → should show part details

### 📊 Stock Screen
- [ ] Tab switches to Stock
- [ ] Search bar visible
- [ ] Total items and quantity summary cards show
- [ ] Empty state if no stock
- [ ] Floating "+" button works
- [ ] Add Stock dialog opens:
  - [ ] Part ID field
  - [ ] Quantity field
  - [ ] Location ID field
- [ ] Low stock items highlighted in red (qty < 5)
- [ ] Click item → bottom sheet shows details:
  - [ ] Part name
  - [ ] Location
  - [ ] Quantity and allocated
  - [ ] Serial/batch info if present

**Test Scenario:**
1. Click "+" → Add Part ID 1, Qty 2, Location 1
2. Add Part ID 2, Qty 100, Location 2
3. First item should show low stock warning (red)
4. Search for part/location → filters correctly

### 🛒 Orders Screen
- [ ] Orders tab shows 3 sub-tabs:
  - [ ] Purchase Orders
  - [ ] Sales Orders
  - [ ] Build Orders
- [ ] All tabs load (show empty state or data)
- [ ] Each order shows:
  - [ ] Reference number
  - [ ] Supplier/Customer name
  - [ ] Created date
  - [ ] Status badge (color-coded)
- [ ] Click order → bottom sheet with details
- [ ] Floating "+" adds purchase order
- [ ] Dialog fields: Reference, Supplier ID
- [ ] Add button creates order

**Test Scenario:**
1. Navigate to Orders → Check all 3 tabs
2. Click "+" → Add PO reference "PO-001", Supplier 1
3. Verify order appears in Purchase Orders list
4. Tap order → see full details
5. Switch tabs → verify tab navigation works

### 🏢 Companies Screen
- [ ] Companies tab shows 3 sub-tabs:
  - [ ] All Companies
  - [ ] Suppliers
  - [ ] Customers
- [ ] Search bar filters by company name/email
- [ ] Each company card shows:
  - [ ] Company name
  - [ ] Email and phone
  - [ ] Type badges (Supplier/Customer/Manufacturer)
- [ ] Click company → bottom sheet with:
  - [ ] Full company info
  - [ ] Contact details
  - [ ] Location (country/state/city)
  - [ ] Creation date
- [ ] Floating "+" adds company
- [ ] Add dialog: Name, Email, Phone, checkboxes for types
- [ ] Tab filtering works correctly

**Test Scenario:**
1. Click "+" → Add "ABC Electronics"
2. Email: contact@abc.com, Phone: 123-456
3. Check "Supplier" checkbox
4. Verify appears in Suppliers tab
5. Search for "abc" → filters correctly

## 🔍 Error Handling Tests

### Test API Disconnection
1. Stop InvenTree backend:
   ```bash
   # Kill the server
   Ctrl+C in server terminal
   ```
2. In Flutter app, click refresh
3. Expected: Error widget shows with "Connection refused" message
4. Test "Retry" button works
5. Restart backend and retry

### Test Invalid Data
1. Add part with empty name → should show validation
2. Add stock with non-numeric ID → should warn
3. Add order with missing fields → should prevent submission

### Test Loading States
1. Force slow network (developer tools if available)
2. Navigate to screens
3. Should show loading spinner
4. Should display data when loaded

## 📈 Performance Tests

- [ ] App launches in < 3 seconds
- [ ] Screen transitions smooth (no lag)
- [ ] Scrolling lists is smooth
- [ ] Search updates quickly
- [ ] Modal opens/closes smoothly
- [ ] No memory leaks (task manager)

## 🔧 Debugging Tips

### Check Console Output
```bash
# During flutter run, watch for:
# 1. API errors
# 2. JSON parsing errors
# 3. State management issues
```

### Common Issues & Solutions

**Issue:** App crashes on startup
```
Solution: 
1. Check Flutter doctor
2. Verify pubspec.yaml has all dependencies
3. Run: flutter clean && flutter pub get
```

**Issue:** "Connection refused" error
```
Solution:
1. Verify InvenTree running: curl http://127.0.0.1:8000/api/
2. Check firewall settings
3. Restart both InvenTree and Flutter app
```

**Issue:** Data not displaying
```
Solution:
1. Check API client authentication (admin:admin@123)
2. Verify backend has data (curl endpoints)
3. Check Flutter console for parsing errors
4. Add some test data to InvenTree
```

**Issue:** Buttons not responding
```
Solution:
1. Check for async operations blocking UI
2. Verify Provider listeners are connected
3. Check for null values in callbacks
```

## 📊 API Testing

### Quick API Tests (Before testing Flutter)

```bash
# Test auth works
curl -u admin:admin@123 http://127.0.0.1:8000/api/part/

# Test stock endpoint
curl -u admin:admin@123 http://127.0.0.1:8000/api/stock/

# Test orders endpoint
curl -u admin:admin@123 http://127.0.0.1:8000/api/order/purchase/

# Test companies endpoint
curl -u admin:admin@123 http://127.0.0.1:8000/api/company/
```

All should return `[]` or list of items (JSON array).

## 📸 Screenshots Checklist

To verify all features work, check these screens:

1. **Main Navigation** - All 5 tabs visible
2. **Dashboard** - Stats cards with data
3. **Parts** - List with search and add dialog
4. **Stock** - Items with low stock warnings
5. **Orders** - 3 tabs with order details
6. **Companies** - 3 tabs with company cards
7. **Error State** - When API fails
8. **Loading State** - When fetching data
9. **Empty State** - When no data available
10. **Details Modal** - Bottom sheets with full info

## ⚙️ Build for Production

```bash
# Build Windows release
flutter build windows --release

# Output location
# build/windows/runner/Release/inventree_app.exe

# Create installer (optional)
# Would require MSIX tools setup
```

## 🎓 Learning Outcomes Covered

✅ **Flutter Basics:**
- Material Design 3
- Widgets and composition
- State management with Provider
- Navigation

✅ **API Integration:**
- REST API consumption
- HTTP Basic Authentication
- JSON parsing
- Error handling

✅ **Architecture:**
- Clean architecture
- Separation of concerns
- Reusable components
- Provider pattern

✅ **Advanced Features:**
- Search and filtering
- Tabbed interfaces
- Modal dialogs
- Status indicators

✅ **Code Quality:**
- Git version control
- Clean commits
- Proper documentation
- Null safety

## 📝 Submission Checklist

- [x] Flutter app created with 5+ major features
- [x] All CRUD operations working (Create, Read, Update)
- [x] API integration complete
- [x] Clean architecture implemented
- [x] Git commits with proper messages
- [x] Error handling and loading states
- [x] Responsive UI design
- [x] Material 3 design system
- [x] Comprehensive documentation
- [x] README and guides provided

---

**For any issues, refer to:**
1. FLUTTER_ASSIGNMENT.md - Detailed feature list
2. API_REFERENCE.md - API endpoints
3. flutter_app/README.md - Project README
4. Flutter docs: https://flutter.dev/docs
5. InvenTree docs: https://docs.inventree.org/

**Test Duration:** ~15-20 minutes for full coverage  
**Estimated Score Factors:** Features implemented, code quality, git commits, documentation
