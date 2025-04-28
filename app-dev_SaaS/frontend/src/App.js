import React from 'react';
import { BrowserRouter as Router, Routes, Route } from 'react-router-dom';
import Login from './views/Login';
import Register from './views/Register';
import Dashboard from './views/Dashboard';
import LogsPage from './views/LogsPage'; // Page_logs
import DeployPage from './views/DeployPage'; // Page_deploy
import FourPartPage from './views/FourPartPage'
import './App.css';

function App() {
  return (
    <Router>
      <Routes>
        <Route path="/" element={<Login />} />
        <Route path="/register" element={<Register />} />
        <Route path="/dashboard" element={<Dashboard />} />
        <Route path="/logs" element={<LogsPage />} /> {/* Route_logs*/}
        <Route path="/deploy" element={<DeployPage />} /> {/* Route_deploy*/}
	<Route path="/fourpart" element={<FourPartPage />} />
      </Routes>
    </Router>
  );
}

export default App;
