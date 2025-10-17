import React from 'react';

function MinimalTest() {
  return (
    <div style={{
      padding: '50px',
      textAlign: 'center',
      background: '#1a1a2e',
      minHeight: '100vh',
      color: 'white'
    }}>
      <h1>✅ React Working!</h1>
      <p>Env variables test:</p>
      <pre style={{
        background: '#0a0a0a',
        padding: '20px',
        borderRadius: '5px',
        textAlign: 'left',
        maxWidth: '600px',
        margin: '20px auto'
      }}>
        {JSON.stringify({
          SUPABASE_URL: process.env.REACT_APP_SUPABASE_URL || 'NOT SET',
          SUPABASE_KEY: process.env.REACT_APP_SUPABASE_ANON_KEY ? 'SET ✅' : 'NOT SET ❌',
          API_URL: process.env.REACT_APP_API_URL || 'NOT SET'
        }, null, 2)}
      </pre>
    </div>
  );
}

export default MinimalTest;
