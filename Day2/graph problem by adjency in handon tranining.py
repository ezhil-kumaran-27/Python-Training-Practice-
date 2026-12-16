# 1. Create adjacency list
graph = {
    "Python Basics": ["Advanced Python"],
    "Advanced Python": ["Machine Learning"],
    "SQL Basics": ["Data Analytics"],
    "Machine Learning": [],
    "Data Analytics": []
}
# 2. Print connected courses
print("Connected courses:")
print(graph["Python Basics"])
# 3. Print all vertices
print("\nAll vertices:")
for course in graph:
    print(course)
# 4. Create adjacency matrix
courses = list(graph.keys())
matrix = []
for i in range(len(courses)):
    row = []
    for j in range(len(courses)):
        row.append(0)
    matrix.append(row)
# Add edges to matrix
for i in range(len(courses)):
    for connected_course in graph[courses[i]]:
        j = courses.index(connected_course)
        matrix[i][j] = 1
# Print matrix
print("\nAdjacency Matrix:")

for row in matrix:
    print(row)
