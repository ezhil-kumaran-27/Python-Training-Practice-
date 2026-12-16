learn_id=[101,102,103,101,104,102,105]
seen=set()
duplicate=set()
for learner_id in learn_id:
    if learner_id in seen:
        duplicate.add(learner_id)
    else:
        seen.add(learner_id)
    
print(sorted(duplicate))

print("=================")
courses = {
    "Python Basics": ["Advanced Python"],
    "Advanced Python": ["Machine Learning"],
    "SQL": ["Data Analytics"],
    "Machine Learning": []
}
from collection import deque
def dfs(courses,start,target):
    queue=deque([[start]])
    visited=set()
    while queue:
        path=queue.popleft()
        courses=path[-1]
        
        if course==target:
            return path 
        if course not in visited:
            visited.add(course)
            for neighbour in course[course]:
                new_path=path+[neighbour]
                queue.append(new_path)
    return None
result = bfs(courses,"Python Basics", "Machine Learning")
print(result)
