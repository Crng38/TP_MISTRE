class Board:
    def __init__(self, width=10, height=20):
        self.width = width
        self.height = height
        self.grid = [[0 for _ in range(width)] for _ in range(height)]

    def is_valid_pos(self, coords, offset_x, offset_y):
        for x, y in coords:
            nx, ny = x + offset_x, y + offset_y
            if nx < 0 or nx >= self.width or ny >= self.height:
                return False
            if ny >= 0 and self.grid[ny][nx] != 0:
                return False
        return True

    def place(self, coords, offset_x, offset_y, shape_name):
        for x, y in coords:
            if y + offset_y >= 0:
                self.grid[y + offset_y][x + offset_x] = shape_name

    def clear_lines(self):
        lines_cleared = 0
        new_grid = []
        for y in range(self.height):
            if all(self.grid[y][x] != 0 for x in range(self.width)):
                lines_cleared += 1
            else:
                new_grid.append(self.grid[y])
        
        while len(new_grid) < self.height:
            new_grid.insert(0, [0 for _ in range(self.width)])
            
        self.grid = new_grid
        return lines_cleared