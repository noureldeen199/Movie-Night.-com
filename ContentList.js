import React, {useEffect, useState} from 'react';
import axios from 'axios';

export default function ContentList() {
  const [items, setItems] = useState([]);

  useEffect(() => {
    // Replace with your API endpoint
    axios.get('/api/content').then(res => setItems(res.data)).catch(err => {
      console.error(err);
      // Placeholder demo content:
      setItems([
        {id: '1', title: 'فيلم مثال', type: 'movie', language: 'Arabic'},
        {id: '2', title: 'مسلسل مثال', type: 'series', language: 'Foreign'},
      ]);
    });
  }, []);

  return (
    <div>
      <button style={{marginBottom:12}}>إضافة محتوى جديد</button>
      <table style={{width:'100%', borderCollapse:'collapse'}}>
        <thead>
          <tr>
            <th>Title</th><th>Type</th><th>Language</th><th>Actions</th>
          </tr>
        </thead>
        <tbody>
          {items.map(it => (
            <tr key={it.id}>
              <td>{it.title}</td>
              <td>{it.type}</td>
              <td>{it.language}</td>
              <td>
                <button>تعديل</button>
                <button style={{marginLeft:8}}>حذف</button>
              </td>
            </tr>
          ))}
        </tbody>
      </table>
    </div>
  );
}
