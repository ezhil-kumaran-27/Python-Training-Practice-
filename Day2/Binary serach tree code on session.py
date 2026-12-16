class Node:
    def __init__(self,value):
        self.value=value
        self.left =None
        self.right=None
 
 
def insert(root,value):
    if root is None:
        return Node(value)
 
    if value<root.value:
        root.left=insert(root.left,value)
    elif value>root.value:
        root.right=insert(root.right,value)
 
    return root
 
def inorder(root):
    if root:
        inorder(root.left)
        print(root.value)
        inorder(root.right)
 
def preorder(root):
    if root:
        print(root.value)
        preorder(root.left)
        preorder(root.right)
 
def postorder(root):
    if root:
        postorder(root.left)
        postorder(root.right)
        print(root.value)
 
def search(root,target):
    if root is None:
        return False
 
    if root.value == target:
        return True
 
    if target<root.value:
        return search(root.left,target)
 
    return search(root.right,target)
 
# categories =["Python","Java","Cloud","AI","SQL"]
categories=[1,2,3,4,5,6,7]
root = None
 
for category in categories:
    root=insert(root,category)
print("Inorder:---")
inorder(root)
print("preorder:---")
preorder(root)
print("Postorder:---")
postorder(root)
print("Seraching in tree")
print(search(root,3))
 
 
