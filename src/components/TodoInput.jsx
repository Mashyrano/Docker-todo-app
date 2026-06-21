import { useState } from "react";

const TodoInput = ({onAddTodo}) => {

    const [valueInput, setValueInput] = useState("");
    const [loading, setLoading] = useState(false);

    const handleSubmit = async (e) => {
        e.preventDefault();
        if (valueInput.trim() !== ""){
            setLoading(true);
            try {
                await onAddTodo(valueInput);
                setValueInput("");
            } catch (error) {
                console.error('Error adding todo:', error);
            } finally {
                setLoading(false);
            }
        }
    }

    return (
        <form onSubmit={handleSubmit}>
            <input 
                type="text" 
                value={valueInput}
                onChange={(e)=>setValueInput(e.target.value)}
                placeholder="Add a new todo..."
                disabled={loading}
            />
            <button type="submit" disabled={loading}>
                {loading ? "Adding..." : "Add"}
            </button>
        </form>
    )
}

export default TodoInput;