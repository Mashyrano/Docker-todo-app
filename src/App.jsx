import { useReducer, useState } from 'react'
import { todoReducer } from './reducers/todoReducer';
import './App.css'
import TodoInput from './components/TodoInput';
import TodoList from './components/TodoList';
import FilterBar from './components/FilterBar';

const FILTERS = {
  ALL: "All",
  ACTIVE: "Active",
  COMPLETED: "Completed",
};

function App() {

  const initialState = {
    todos: [],
    filter: FILTERS.ALL,
  };
  const [todos, dispatch] = useReducer(todoReducer, initialState);
  
  const handleAddTodo = (todo) => {
    dispatch({ type: "ADD_TODO", payload: todo });
  }

  const handleToggleTodo = (id) => {
    dispatch({ type: "TOGGLE_TODO", payload: id });
  }

  const handleDeleteTodo = (id) => {
    dispatch({ type: "DELETE_TODO", payload: id });
  }

  const handleClearCompleted = () => {
    dispatch({type: "CLEAR_COMPLETED"});
  }

  const handleFilterTodos = (filter) => {
    dispatch({ type: "SET_FILTER", payload: filter });
  }

  const visibleTodos = todos.todos.filter(todo => {
    if (todos.filter === FILTERS.ACTIVE) return !todo.completed;
    if (todos.filter === FILTERS.COMPLETED) return todo.completed;
    return true;
  });


  return (
    <>
      <TodoInput onAddTodo={handleAddTodo}/>
      <TodoList todos={visibleTodos} onToggleTodo={handleToggleTodo} onDelete={handleDeleteTodo}/>
      <FilterBar  filters={FILTERS} onFilter={handleFilterTodos} filter={todos.filter} />
      <button onClick={handleClearCompleted}>Clear Completed</button>
    </>
  )
}

export default App
