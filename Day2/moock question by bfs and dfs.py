
from collections import deque

# 1. Create graph
graph = {
    "Python Basics": ["Advanced Python", "SQL Basics"],
    "Advanced Python": ["Machine Learning"],
    "SQL Basics": ["Data Analytics"],
    "Machine Learning": ["Deep Learning"],
    "Data Analytics": ["Deep Learning"],
    "Deep Learning": []
}

# 2. BFS
def bfs(graph, start):
    visited = set()
    queue = deque([start])

    while queue:
        course = queue.popleft()

        if course not in visited:
            print(course, end=" ")
            visited.add(course)

            for neighbour in graph[course]:
                if neighbour not in visited:
                    queue.append(neighbour)

# 3. DFS
def dfs(graph, course, visited=None):
    if visited is None:
        visited = set()

    if course not in visited:
        print(course, end=" ")
        visited.add(course)

        for neighbour in graph[course]:
            dfs(graph, neighbour, visited)

# 4. Cycle detection
def has_cycle(graph):
    visited = set()
    rec_stack = set()

    def check(course):
        visited.add(course)
        rec_stack.add(course)

        for neighbour in graph[course]:
            if neighbour not in visited:
                if check(neighbour):
                    return True
            elif neighbour in rec_stack:
                return True

        rec_stack.remove(course)
        return False

    for course in graph:
        if course not in visited:
            if check(course):
                return True

    return False

# Execute
print("BFS:")
bfs(graph, "Python Basics")

print("\nDFS:")
dfs(graph, "Python Basics")

print("\nCycle exists:", has_cycle(graph))
