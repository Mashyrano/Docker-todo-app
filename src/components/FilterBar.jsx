
const FilterBar = ({onFilter, filters, filter}) => {
    return(
        <div>
            <button 
                style={{ fontWeight: filter === "All" ? "bold" : "normal" }} 
                onClick={()=>onFilter(filters.ALL)}
            >
                All
            </button>
            <button 
                style={{ fontWeight: filter === "Active" ? "bold" : "normal" }} 
                onClick={()=>onFilter(filters.ACTIVE)}
            >
                Active
            </button>
            <button 
                style={{ fontWeight: filter === "Completed" ? "bold" : "normal" }} 
                onClick={()=>onFilter(filters.COMPLETED)}
            >
                Completed
            </button>
        </div>
    )
}

export default FilterBar;