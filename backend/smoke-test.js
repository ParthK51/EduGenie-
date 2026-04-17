const http = require('http');

const testData = JSON.stringify({
    name: "Test User",
    email: "test_" + Date.now() + "@edugenie.com",
    password: "password123",
    role: "student"
});

const options = {
    hostname: 'localhost',
    port: 3000,
    path: '/api/auth/register',
    method: 'POST',
    headers: {
        'Content-Type': 'application/json',
        'Content-Length': testData.length
    }
};

const req = http.request(options, (res) => {
    let body = '';
    res.on('data', (chunk) => body += chunk);
    res.on('end', () => {
        console.log('--- Registration Test ---');
        console.log('Status:', res.statusCode);
        console.log('Response:', body);
        
        // If registration success, try login
        if (res.statusCode === 201) {
            const loginData = JSON.stringify({
                email: JSON.parse(testData).email,
                password: "password123"
            });
            
            const loginOptions = {
                hostname: 'localhost',
                port: 3000,
                path: '/api/auth/login',
                method: 'POST',
                headers: {
                    'Content-Type': 'application/json',
                    'Content-Length': loginData.length
                }
            };
            
            const loginReq = http.request(loginOptions, (loginRes) => {
                let loginBody = '';
                loginRes.on('data', (chunk) => loginBody += chunk);
                loginRes.on('end', () => {
                    console.log('\n--- Login Test ---');
                    console.log('Status:', loginRes.statusCode);
                    console.log('Response:', loginBody);
                });
            });
            loginReq.write(loginData);
            loginReq.end();
        }
    });
});

req.on('error', (e) => console.error('Request failed:', e.message));
req.write(testData);
req.end();
