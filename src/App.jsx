import { useState, useEffect } from 'react'
import './App.css'
import TodoInput from './components/TodoInput';
import TodoList from './components/TodoList';
import FilterBar from './components/FilterBar';

const FILTERS = {
  ALL: "All",
  ACTIVE: "Active",
  COMPLETED: "Completed",
};

const API_URL = import.meta.env.VITE_API_URL || 'http://localhost:3000';

function App() {
  const [todos, setTodos] = useState([]);
  const [filter, setFilter] = useState(FILTERS.ALL);
  const [loading, setLoading] = useState(true);
  const [error, setError] = useState(null);

  // Fetch todos from API
  useEffect(() => {
    fetchTodos();
  }, []);

  const fetchTodos = async () => {
    try {
      setLoading(true);
      const response = await fetch(`${API_URL}/api/todos`);
      if (!response.ok) throw new Error('Failed to fetch todos');
      const data = await response.json();
      setTodos(data);
      setError(null);
    } catch (err) {
      console.error('Error fetching todos:', err);
      setError('Failed to load todos. Make sure the backend is running.');
      setTodos([]);
    } finally {
      setLoading(false);
    }
  };

  const handleAddTodo = async (todoText) => {
    try {
      const response = await fetch(`${API_URL}/api/todos`, {
        method: 'POST',
        headers: { 'Content-Type': 'application/json' },
        body: JSON.stringify({ text: todoText }),
      });
      if (!response.ok) throw new Error('Failed to add todo');
      const newTodo = await response.json();
      setTodos([newTodo, ...todos]);
    } catch (err) {
      console.error('Error adding todo:', err);
      setError('Failed to add todo');
    }
  };

  const handleToggleTodo = async (id) => {
    try {
      const todo = todos.find(t => t.id === id);
      const response = await fetch(`${API_URL}/api/todos/${id}`, {
        method: 'PATCH',
        headers: { 'Content-Type': 'application/json' },
        body: JSON.stringify({ completed: !todo.completed }),
      });
      if (!response.ok) throw new Error('Failed to toggle todo');
      const updatedTodo = await response.json();
      setTodos(todos.map(t => t.id === id ? updatedTodo : t));
    } catch (err) {
      console.error('Error toggling todo:', err);
      setError('Failed to toggle todo');
    }
  };

  const handleDeleteTodo = async (id) => {
    try {
      const response = await fetch(`${API_URL}/api/todos/${id}`, {
        method: 'DELETE',
      });
      if (!response.ok) throw new Error('Failed to delete todo');
      setTodos(todos.filter(t => t.id !== id));
    } catch (err) {
      console.error('Error deleting todo:', err);
      setError('Failed to delete todo');
    }
  };

  const handleClearCompleted = async () => {
    try {
      const response = await fetch(`${API_URL}/api/todos`, {
        method: 'DELETE',
      });
      if (!response.ok) throw new Error('Failed to clear completed todos');
      setTodos(todos.filter(t => !t.completed));
    } catch (err) {
      console.error('Error clearing completed todos:', err);
      setError('Failed to clear completed todos');
    }
  };

  const visibleTodos = todos.filter(todo => {
    if (filter === FILTERS.ACTIVE) return !todo.completed;
    if (filter === FILTERS.COMPLETED) return todo.completed;
    return true;
  });

  if (loading) return <div style={{ padding: '20px' }}>Loading todos...</div>;

  return (
    <>
      <div style={{ padding: '20px' }}>
        <h1>Todo App</h1>
        {error && <div style={{ color: 'red', marginBottom: '10px' }}>{error}</div>}
        <TodoInput onAddTodo={handleAddTodo}/>
        <FilterBar filters={FILTERS} onFilter={setFilter} filter={filter} />
        <TodoList todos={visibleTodos} onToggleTodo={handleToggleTodo} onDelete={handleDeleteTodo}/>
        <button onClick={handleClearCompleted} style={{ marginTop: '10px' }}>Clear Completed</button>
        <p style={{ marginTop: '10px', color: '#666', fontSize: '12px' }}>
          Connected to: {API_URL}
        </p>
      </div>
    </>
  )
}

export default App
