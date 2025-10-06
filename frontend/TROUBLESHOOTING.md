# Backend Connection Troubleshooting Guide

If you're seeing "Not Connected" in the onboarding screen, follow these steps to diagnose and fix the issue:

## 🔍 **Step 1: Check Console Logs**

Run the app and check the console output. You should see detailed logs like:
```
🔍 Checking backend connection to: http://192.168.142.213:3000
✅ Network and host connectivity confirmed
📡 Trying endpoint: /
❌ Endpoint / failed: [error details]
```

## 🌐 **Step 2: Verify Network Connectivity**

### Check if your device/emulator can reach the internet:
- Try opening a web browser and visiting `google.com`
- If this fails, you have a general network issue

### Check if your device can reach the backend host:
- The app will automatically test connectivity to `192.168.142.213:3000`
- Look for logs showing "Cannot reach backend host"

## 🖥️ **Step 3: Verify Backend Server**

### Check if your backend is running:
```bash
# On your backend machine
curl http://localhost:3000/
# or
curl http://192.168.142.213:3000/
```

### Check if the backend is accessible from other devices:
```bash
# From another device on the same network
curl http://192.168.142.213:3000/
```

## 🔧 **Step 4: Common Issues & Solutions**

### Issue: "Cannot reach backend host"
**Possible causes:**
1. Backend server is not running
2. Firewall blocking port 3000
3. Backend is only listening on localhost, not external IP

**Solutions:**
1. Start your backend server
2. Check firewall settings
3. Ensure backend listens on `0.0.0.0:3000`, not just `localhost:3000`

### Issue: "All endpoints failed"
**Possible causes:**
1. Backend is running but doesn't have the expected endpoints
2. CORS issues
3. Authentication required for endpoints

**Solutions:**
1. Check what endpoints your backend actually provides
2. Add CORS headers to your backend
3. Check if endpoints require authentication

### Issue: "Network connectivity confirmed but API fails"
**Possible causes:**
1. Backend server is running but not responding properly
2. Port 3000 is blocked
3. Backend is configured incorrectly

**Solutions:**
1. Check backend server logs for errors
2. Verify backend configuration
3. Test with a simple endpoint like `/health`

## 📱 **Step 5: Use Debug Tools**

### In the app:
1. Tap the "Debug" button below the connection status
2. Review the network diagnostics
3. Check each diagnostic item:
   - **Network Available**: Should be `true`
   - **Backend Reachable**: Should be `true`
   - **URL Parsed**: Should be `true`

### Manual testing:
```bash
# Test basic connectivity
ping 192.168.142.213

# Test port connectivity
telnet 192.168.142.213 3000

# Test HTTP connectivity
curl -v http://192.168.142.213:3000/
```

## 🔄 **Step 6: Update Configuration**

If you need to change the backend URL:

1. **Edit `lib/config/app_config.dart`:**
```dart
class AppConfig {
  static const String baseUrl = 'http://YOUR_NEW_IP:3000';
  // ... rest of config
}
```

2. **Common IP addresses:**
   - **Android Emulator**: `http://10.0.2.2:3000`
   - **iOS Simulator**: `http://localhost:3000`
   - **Real Device**: `http://YOUR_COMPUTER_IP:3000`

## 🚨 **Step 7: Emergency Fixes**

### If nothing else works:

1. **Restart everything:**
   - Backend server
   - Flutter app
   - Emulator/device
   - Router (if network issues persist)

2. **Check backend logs:**
   - Look for error messages
   - Check if server is binding to correct address

3. **Verify network configuration:**
   - Ensure backend and device are on same network
   - Check for VPN interference
   - Verify no proxy settings

## 📞 **Getting Help**

If you're still having issues:

1. **Check the console logs** and share the relevant error messages
2. **Use the Debug button** in the app and share the diagnostic results
3. **Verify your backend configuration** and share relevant details
4. **Test with a simple endpoint** like `/health` or `/status`

## 🔍 **Debug Checklist**

- [ ] Backend server is running
- [ ] Backend is listening on `0.0.0.0:3000` (not just localhost)
- [ ] Firewall allows connections to port 3000
- [ ] Device/emulator can reach the backend IP
- [ ] Backend has at least one working endpoint
- [ ] No CORS issues
- [ ] Network configuration is correct

---

**Remember**: The app will now use the correct backend IP: `192.168.142.213:3000`. Always check the console logs first for specific error messages! 