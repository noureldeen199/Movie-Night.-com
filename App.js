import React from 'react';
import ContentList from './components/ContentList';

function App() {
  return (
    <div style={{padding:20, background:'#0B0F17', color:'#fff', minHeight: '100vh'}}>
      <h1>Movie Night - Admin Panel</h1>
      <ContentList />
    </div>
  );
}

export default App;
