class CommentsController < ApplicationController
  def create
    @comment = Comment.new(comment_params)

    if @comment.save
      redirect_to @comment.post, notice: "Comentário foi criado com sucesso."
    else
      redirect_to @comment.post, alert: "Ocorreu um erro ao criar o comentário."
    end
  end

  private

  def comment_params
    params.require(:comment).permit(:post_id, :autor, :body)
  end
end
