import { useEffect, useState } from "react"

function App() {
  const [obras, setObras] = useState([])

  useEffect(() => {
    fetch("http://localhost:8081/obras")
      .then(res => res.json())
      .then(data => setObras(data))
  }, [])

  return (
    <div>
      <h1>Lista de Obras</h1>

      {obras.length === 0 ? (
        <p>Nenhuma obra ainda...</p>
      ) : (
        obras.map((obra) => (
          <div key={obra.id}>
            <p><strong>{obra.titulo}</strong></p>
            <p>{obra.autor}</p>
            <p>{obra.genero}</p>
            <hr />
          </div>
        ))
      )}
    </div>
  )
}

export default App