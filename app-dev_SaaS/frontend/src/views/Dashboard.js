import React from 'react';

const Dashboard = () => {
  return (
    <div>
      <h2>Dashboard</h2>
      <div>
        <h3>Gestion d'infrastructures</h3>
        <p>Outils et déploiements</p>
      </div>
      <div>
        <h3>Environnement de Test</h3>
        <p>Simulations et QA</p>
      </div>
      <div>
        <h3>Environnement de Développement</h3>
        <p>Accès aux services</p>
      </div>
      <div>
        <h3>Git</h3>
        <a href="http://localhost:3002">Accéder au Git</a>
      </div>
      <div>
        <h3>Config GitLab Runner</h3>
        <p>Gestion des runners CI/CD</p>
      </div>
    </div>
  );
};

export default Dashboard;
