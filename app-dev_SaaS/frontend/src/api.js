// Le backend est sur le port 3000 selon docker-compose
const API_URL = 'http://localhost:3000/auth';

export const register = async (email, password) => {
  try {
    const response = await fetch(`${API_URL}/register`, {
      method: 'POST',
      headers: { 'Content-Type': 'application/json' },
      body: JSON.stringify({ email, password })
    });
    
    if (!response.ok) {
      throw new Error('Erreur réseau');
    }
    
    return await response.json();
  } catch (error) {
    console.error("Erreur d'inscription:", error);
    throw error;
  }
};

export const login = async (email, password) => {
  try {
    const response = await fetch(`${API_URL}/login`, {
      method: 'POST',
      headers: { 'Content-Type': 'application/json' },
      body: JSON.stringify({ email, password })
    });
    
    if (!response.ok) {
      throw new Error('Erreur réseau');
    }
    
    return await response.json();
  } catch (error) {
    console.error("Erreur de connexion:", error);
    throw error;
  }
};
