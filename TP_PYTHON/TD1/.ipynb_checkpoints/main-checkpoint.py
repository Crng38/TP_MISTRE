import tkinter as tk
from game import Game
from shapes import SHAPES

CELL_SIZE = 30

class TetrisApp:
    def __init__(self, root):
        self.root = root
        self.game = Game()
        self.canvas = tk.Canvas(root, width=10*CELL_SIZE, height=20*CELL_SIZE, bg='black')
        self.canvas.pack()
        self.score_label = tk.Label(root, text="Score: 0")
        self.score_label.pack()
        self.root.bind("<Left>", lambda e: self.game.move(-1, 0) or self.draw())
        self.root.bind("<Right>", lambda e: self.game.move(1, 0) or self.draw())
        self.root.bind("<Up>", lambda e: self.game.rotate() or self.draw())
        self.root.bind("<Down>", lambda e: self.game.move(0, 1) or self.draw())
        self.loop()

    def draw(self):
        self.canvas.delete("all")
        for y in range(self.game.board.height):
            for x in range(self.game.board.width):
                val = self.game.board.grid[y][x]
                if val != 0:
                    color = SHAPES.get(val, {}).get('color', 'gray')
                    self.canvas.create_rectangle(x*CELL_SIZE, y*CELL_SIZE, (x+1)*CELL_SIZE, (y+1)*CELL_SIZE, fill=color)
        
        if not self.game.game_over:
            color = SHAPES.get(self.game.current_shape, {}).get('color', 'gray')
            for x, y in self.game.get_coords():
                px, py = self.game.x + x, self.game.y + y
                if py >= 0:
                    self.canvas.create_rectangle(px*CELL_SIZE, py*CELL_SIZE, (px+1)*CELL_SIZE, (py+1)*CELL_SIZE, fill=color)
        self.score_label.config(text=f"Score: {self.game.score}")

    def loop(self):
        if not self.game.game_over:
            self.game.step()
            self.draw()
            self.root.after(100, self.loop)
        else:
            self.canvas.create_text(150, 300, text="GAME OVER", fill="white", font=("Arial", 24))

if __name__ == "__main__":
    root = tk.Tk()
    app = TetrisApp(root)
    root.mainloop()