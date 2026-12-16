from collections import deque
#Graph using adjacency list
graph = {
    "Python Basics": ["Advanced Python"],
    "Advanced Python": ["Machine Learning"],
    "Machine Learning": [],
    "SQL Basics": ["Data Analytics"],
    "Data Analytics": []
}
print("Adjacency List:")
print(graph)
#Graph using adjacency matrix
nodes = list(graph.keys())
matrix = []
for node in nodes:
    row = []
    for neighbor in nodes:
        if neighbor in graph[node]:
            row.append(1)
        else:
            row.append(0)
    matrix.append(row)

print("\nAdjacency Matrix:")

print("     ", nodes)

for i in range(len(nodes)):
    print(nodes[i], matrix[i])
#BFS Traversal
def bfs(graph, start):
    visited = set()
    queue = deque([start])

    visited.add(start)

    while queue:
        node = queue.popleft()
        print(node, end=" ")

        for neighbor in graph[node]:
            if neighbor not in visited:
                visited.add(neighbor)
                queue.append(neighbor)
#DFS Traversal
def dfs(graph, start, visited=None):
    if visited is None:
        visited = set()
    visited.add(start)
    print(start, end=" ")
    for neighbor in graph[start]:
        if neighbor not in visited:
            dfs(graph, neighbor, visited)
#BFS to find a path
def find_path(graph, start, target):
    queue = deque([(start, [start])])
    visited = {start}
    while queue:
        node, path = queue.popleft()

        if node == target:
            return path

        for neighbor in graph[node]:
            if neighbor not in visited:
                visited.add(neighbor)
                queue.append((neighbor, path + [neighbor]))
    return None
print("\n\nBFS Traversal:")
bfs(graph, "Python Basics")
print("\n\nDFS Traversal:")
dfs(graph, "Python Basics")
print("\n\nPath from Python Basics to Machine Learning:")
print(find_path(graph, "Python Basics", "Machine Learning"))
