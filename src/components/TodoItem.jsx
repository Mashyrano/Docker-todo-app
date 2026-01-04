const TodoItem = ({todo, onToggleTodo, onDelete}) => {
  return (
    <li 
      onClick={()=>onToggleTodo(todo.id)} 
      style={{ textDecoration: todo.completed ? 'line-through':'none', cursor:'pointer'}}
    >
      {todo.text}
      <button 
        onClick={(e)=>{
          e.stopPropagation();
          onDelete(todo.id);
        }}
      >
        Delete
      </button>
    </li>
  )
}

export default TodoItem;