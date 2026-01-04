import { useState } from "react";

const TodoInput = ({onAddTodo}) => {

    const [valueInput, setValueInput] = useState("");

    const handleSubmit = (e) => {
        e.preventDefault();
        if (valueInput.trim() !== ""){
            onAddTodo({id:Date.now(), text:valueInput, completed:false});
            setValueInput("");
        }
    }

    return (
        <form onSubmit={handleSubmit}>
            <input 
                type="text" 
                value={valueInput}
                onChange={(e)=>setValueInput(e.target.value)}
            />
            <button type="submit">Add</button>
        </form>
    )
}

export default TodoInput;