class TodosController < ApplicationController
  def index
    @todos = Todo.order(created_at: :desc)

    if params[:keyword].present?
      @todos = @todos.where("title LIKE ?", "%#{params[:keyword]}%")
    end
    
    @todo = Todo.new
  end

  def create
    @todo = Todo.new(todo_params)

    if @todo.save
      redirect_to todos_path, notice: "ToDoを追加しました"
    else
      @todos = Todo.order(created_at: :desc)
      render :index, status: :unprocessable_entity
    end
  end

  def update
    @todo = Todo.find(params[:id])
    @todo.update(completed: !@todo.completed)

    redirect_to todos_path
  end

  def destroy
    @todo = Todo.find(params[:id])
    @todo.destroy

    redirect_to todos_path, notice: "ToDoを削除しました"
  end

  private

  def todo_params
    params.require(:todo).permit(:title)
  end
end