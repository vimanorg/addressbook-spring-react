import React, { useEffect, useState } from 'react';
import axios from 'axios';

function App() {
  const [contacts, setContacts] = useState([]);

  useEffect(() => {
    axios.get('/api/contacts')
      .then(response => setContacts(response.data))
      .catch(error => console.error('Error fetching contacts:', error));
  }, []);

  return (
    <div className="App">
      <h1>AddressBook</h1>
      <ul>
        {contacts.map(contact => (
          <li key={contact.id}>
            {contact.firstname} {contact.lastname} - {contact.email}
          </li>
        ))}
      </ul>
    </div>
  );
}

export default App;