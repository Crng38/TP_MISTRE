import random
from shapes import SHAPES
from board import Board

class Game:
    def __init__(self):
        self.board = Board()
        self.score = 0
        self.game_over = False
        self.spawn_piece()

    def spawn_piece(self):
        self.current_shape = random.choice(list(SHAPES.keys()))
        self.rot_index = 0
        self.x = 3
        self.y = -2
        if not self.board.is_valid_pos(self.get_coords(), self.x, self.y + 1):
            self.game_over = True

    def get_coords(self):
        return SHAPES[self.current_shape]['coords'][self.rot_index]

    def move(self, dx, dy):
        if self.board.is_valid_pos(self.get_coords(), self.x + dx, self.y + dy):
            self.x += dx
            self.y += dy
            return True
        return False    

    def rotate(self):
        max_rot = len(SHAPES[self.current_shape]['coords'])
        old_rot = self.rot_index
        self.rot_index = (self.rot_index + 1) % max_rot
        if not self.board.is_valid_pos(self.get_coords(), self.x, self.y):
            self.rot_index = old_rot

    def step(self):
        if not self.move(0, 1):
            self.board.place(self.get_coords(), self.x, self.y, self.current_shape)
            cleared = self.board.clear_lines()
            self.score += cleared * 100
            self.spawn_piece()
        return self.score