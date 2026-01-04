import TodoItem from "./TodoItem";

const TodoList = ({todos, onToggleTodo, onDelete}) => {
  return (
    <ul>
      {todos.map((todo)=>(
        <TodoItem 
          key={todo.id} 
          todo={todo} 
          onToggleTodo={onToggleTodo} 
          onDelete={onDelete}
        />
      ))}
    </ul>
  )
}

export default TodoList;