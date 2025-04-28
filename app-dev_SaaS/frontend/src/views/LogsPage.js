import React, { useEffect, useState } from 'react';

const LogsPage = () => {
  const [logs, setLogs] = useState([]);

  useEffect(() => {
    fetch('/api/logs')
      .then(response => response.json())
      .then(data => setLogs(data))
      .catch(error => console.error('Error fetching logs:', error));
  }, []);

  return (
    <div className="min-h-screen bg-gray-100 p-6">
      <h2 className="text-2xl font-bold mb-4">Logs</h2>
      <pre className="bg-white p-4 rounded-lg shadow-md">
        {JSON.stringify(logs, null, 2)}
      </pre>
    </div>
  );
};

export default LogsPage;

