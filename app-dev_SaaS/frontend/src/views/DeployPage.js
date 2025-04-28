import React, { useState } from 'react';

const DeployPage = () => {
  const [message, setMessage] = useState('');

  const handleDeploy = async () => {
    try {
      const response = await fetch('/api/deploy', { method: 'POST' });
      const data = await response.json();
      setMessage(data.message);
    } catch (error) {
      console.error('Error triggering deploy:', error);
    }
  };

  return (
    <div className="min-h-screen bg-gray-100 p-6">
      <h2 className="text-2xl font-bold mb-4">Deploy</h2>
      <button
        className="px-4 py-2 text-white bg-blue-500 rounded-lg hover:bg-blue-600"
        onClick={handleDeploy}
      >
        Trigger Deploy
      </button>
      {message && <p className="mt-4">{message}</p>}
    </div>
  );
};

export default DeployPage;

