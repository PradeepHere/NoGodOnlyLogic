# Sydney Features Health Check Dashboard

A real-time health monitoring dashboard for Sydney application features with visual indicators and automated checks.

![Dashboard Preview](https://img.shields.io/badge/Status-Active-brightgreen)
![License](https://img.shields.io/badge/License-MIT-blue)

## 🚀 Features

- **Real-time Health Monitoring** - Track 13 Sydney features simultaneously
- **Visual Status Indicators** - Green (healthy), Red (down), Yellow (checking)
- **Performance Metrics** - Response times, uptime percentages, and service availability
- **Auto-refresh** - Configurable automatic health checks every 30 seconds
- **Responsive Design** - Works on desktop, tablet, and mobile devices
- **Zero Dependencies** - Pure HTML, CSS, and JavaScript

## 📋 Monitored Features

1. Login
2. Registration
3. FEP
4. Pharmacy
5. Claims
6. Prior Authorization
7. Benefits
8. ID Card
9. My Health Dashboard
10. Find Care
11. Bill Pay
12. Profile
13. Spending Accounts

## 🎯 Quick Start

### Option 1: Direct File Access
1. Download `sydney-health-dashboard.html`
2. Open it in any modern web browser
3. That's it! No installation required.

### Option 2: GitHub Pages (Recommended for sharing)
1. Fork this repository
2. Go to Settings → Pages
3. Select `main` branch as source
4. Your dashboard will be live at: `https://yourusername.github.io/NoGodOnlyLogic/sydney-health-dashboard.html`

### Option 3: Local Web Server
```bash
# Using Python 3
python -m http.server 8000

# Using Node.js
npx http-server

# Then open: http://localhost:8000/sydney-health-dashboard.html
```

## 🔧 Configuration

### Connecting to Real APIs

To connect to actual Sydney service endpoints, modify the `checkFeatureHealth()` function:

```javascript
async function checkFeatureHealth(feature) {
    const startTime = Date.now();
    
    try {
        // Replace with actual API call
        const response = await fetch(feature.endpoint, {
            method: 'GET',
            headers: {
                'Authorization': 'Bearer YOUR_TOKEN',
                'Content-Type': 'application/json'
            }
        });
        
        const responseTime = Date.now() - startTime;
        const isHealthy = response.ok;
        
        const state = featureStates[feature.id];
        state.status = isHealthy ? 'healthy' : 'unhealthy';
        state.responseTime = responseTime;
        state.lastChecked = new Date();
        
        if (!isHealthy) {
            state.uptime = Math.max(0, state.uptime - 5);
        } else {
            state.uptime = Math.min(100, state.uptime + 0.5);
        }
        
        updateFeatureCard(feature);
    } catch (error) {
        console.error(`Health check failed for ${feature.name}:`, error);
        // Handle error state
    }
}
```

### Customizing Endpoints

Edit the `features` array in the JavaScript section:

```javascript
const features = [
    { id: 'login', name: 'Login', endpoint: 'https://api.sydney.com/auth/login' },
    { id: 'registration', name: 'Registration', endpoint: 'https://api.sydney.com/auth/register' },
    // Add or modify features as needed
];
```

### Adjusting Auto-refresh Interval

Change the interval in the `toggleAutoRefresh()` function:

```javascript
// Default: 30 seconds (30000ms)
autoRefreshInterval = setInterval(checkAllHealth, 30000);

// Change to 60 seconds:
autoRefreshInterval = setInterval(checkAllHealth, 60000);
```

## 📊 Dashboard Controls

- **🔄 Refresh All** - Manually trigger health checks for all services
- **✓ Simulate All Healthy** - Set all services to healthy status (for demos)
- **⚠ Simulate Failures** - Randomly mark some services as down (for testing)
- **Auto-refresh Toggle** - Enable/disable automatic health checks

## 🎨 Customization

### Changing Colors

Edit the CSS variables in the `<style>` section:

```css
/* Healthy status - currently green */
.status-indicator.healthy {
    background: #10b981; /* Change this color */
}

/* Unhealthy status - currently red */
.status-indicator.unhealthy {
    background: #ef4444; /* Change this color */
}

/* Background gradient */
body {
    background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
}
```

### Adding More Features

Add new features to the `features` array:

```javascript
const features = [
    // ... existing features
    { id: 'new-feature', name: 'New Feature', endpoint: '/api/new-feature/status' }
];
```

## 🌐 Deployment Options

### 1. GitHub Pages (Free, Recommended)
- Automatic HTTPS
- Custom domain support
- CDN-backed for fast loading
- Zero configuration

### 2. Netlify
```bash
# Install Netlify CLI
npm install -g netlify-cli

# Deploy
netlify deploy --prod
```

### 3. Vercel
```bash
# Install Vercel CLI
npm install -g vercel

# Deploy
vercel --prod
```

### 4. AWS S3 + CloudFront
- Upload to S3 bucket
- Enable static website hosting
- Configure CloudFront for CDN

### 5. Internal Server
- Copy file to web server directory
- Configure appropriate CORS headers if calling external APIs

## 🔒 Security Considerations

⚠️ **Important**: This dashboard is designed for internal monitoring. Consider these security measures:

1. **Authentication**: Add login protection before deploying publicly
2. **API Keys**: Never hardcode API keys in the frontend
3. **CORS**: Configure proper CORS policies on your APIs
4. **Rate Limiting**: Implement rate limiting to prevent abuse
5. **HTTPS**: Always use HTTPS in production

### Adding Basic Authentication

For quick password protection, add this to the HTML:

```javascript
// Add at the beginning of the script section
const PASSWORD = 'your-secure-password';
const enteredPassword = prompt('Enter dashboard password:');
if (enteredPassword !== PASSWORD) {
    document.body.innerHTML = '<h1>Access Denied</h1>';
    throw new Error('Unauthorized');
}
```

## 📱 Browser Compatibility

- ✅ Chrome 90+
- ✅ Firefox 88+
- ✅ Safari 14+
- ✅ Edge 90+
- ✅ Mobile browsers (iOS Safari, Chrome Mobile)

## 🤝 Contributing

Contributions are welcome! Please feel free to submit a Pull Request.

1. Fork the repository
2. Create your feature branch (`git checkout -b feature/AmazingFeature`)
3. Commit your changes (`git commit -m 'Add some AmazingFeature'`)
4. Push to the branch (`git push origin feature/AmazingFeature`)
5. Open a Pull Request

## 📝 License

This project is licensed under the MIT License - see below for details.

```
MIT License

Copyright (c) 2026

Permission is hereby granted, free of charge, to any person obtaining a copy
of this software and associated documentation files (the "Software"), to deal
in the Software without restriction, including without limitation the rights
to use, copy, modify, merge, publish, distribute, sublicense, and/or sell
copies of the Software, and to permit persons to whom the Software is
furnished to do so, subject to the following conditions:

The above copyright notice and this permission notice shall be included in all
copies or substantial portions of the Software.

THE SOFTWARE IS PROVIDED "AS IS", WITHOUT WARRANTY OF ANY KIND, EXPRESS OR
IMPLIED, INCLUDING BUT NOT LIMITED TO THE WARRANTIES OF MERCHANTABILITY,
FITNESS FOR A PARTICULAR PURPOSE AND NONINFRINGEMENT. IN NO EVENT SHALL THE
AUTHORS OR COPYRIGHT HOLDERS BE LIABLE FOR ANY CLAIM, DAMAGES OR OTHER
LIABILITY, WHETHER IN AN ACTION OF CONTRACT, TORT OR OTHERWISE, ARISING FROM,
OUT OF OR IN CONNECTION WITH THE SOFTWARE OR THE USE OR OTHER DEALINGS IN THE
SOFTWARE.
```

## 📧 Support

For issues, questions, or suggestions, please open an issue on GitHub.

## 🙏 Acknowledgments

- Built for Sydney application monitoring
- Inspired by modern DevOps dashboards
- Uses no external dependencies for maximum portability

---

**Made with ❤️ for the Sydney team**
