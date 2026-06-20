class PostsController < ApplicationController
    before_action :set_post, only: :show

    def index
        @posts = Post.all
    end

    def show
    end

    def new
        @post = Post.new
    end

    def create
        @post = Post.new(post_params)
        if @post.save
            redirect_to @post,notice: '叫びの投稿が完了しました'
        else
            flash.now[:alert] = '叫びは空欄では投稿できません'
            render :new, status: :unprocessable_entity
        end
    end

    private

    def set_post
        @post = Post.find(params[:id])
    end

    def post_params
        params.require(:post). permit(:post, :description)
    end
end
