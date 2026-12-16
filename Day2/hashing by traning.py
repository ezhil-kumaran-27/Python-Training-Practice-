# def hash_function(key,size):
#     return key%size
 
# print(hash_function(101,10))
# print(hash_function(111,10))
 
 
class HashTable:
    def __init__(self,size):
        self.size=size
        self.table=[[] for _ in range(size)]
 
    def hash_function(self,key):
        return key%self.size
 
    def insert(self,key,value):
        index=self.hash_function(key)
        self.table[index].append((key,value))
 
    def search(self,key):
        index = self.hash_function(key)
        for sorted_key,value in self.table[index]:
            if sorted_key== key:
                return value
 
        return None
 
ht = HashTable(10)
 
ht.insert(101,"Amit")
ht.insert(102,"Bhagya")
ht.insert(111,"Chetna")
ht.insert(101,"Ezhil")
 
print(ht.search(101))
print(ht.search(111))
