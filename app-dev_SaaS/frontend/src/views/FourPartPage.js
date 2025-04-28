import React from 'react';

const FourPartPage = () => {
  return (
    <div className="min-h-screen bg-gray-100 p-6">
      <h2 className="text-2xl font-bold mb-6">Four Part Page</h2>
      <div className="grid grid-cols-1 md:grid-cols-2 gap-6">
        <div className="bg-white p-6 rounded-lg shadow-md">
          <h3 className="text-xl font-semibold mb-2">Section 1</h3>
          <p>Contenu de la première section</p>
        </div>
        <div className="bg-white p-6 rounded-lg shadow-md">
          <h3 className="text-xl font-semibold mb-2">Section 2</h3>
          <p>Contenu de la deuxième section</p>
        </div>
        <div className="bg-white p-6 rounded-lg shadow-md">
          <h3 className="text-xl font-semibold mb-2">Section 3</h3>
          <p>Contenu de la troisième section</p>
        </div>
        <div className="bg-white p-6 rounded-lg shadow-md">
          <h3 className="text-xl font-semibold mb-2">Section 4</h3>
          <p>Contenu de la quatrième section</p>
        </div>
      </div>
    </div>
  );
};

export default FourPartPage;
