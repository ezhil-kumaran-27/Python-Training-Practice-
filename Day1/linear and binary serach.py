def linear_search(arr, target):
    for i in range(len(arr)):
        if arr[i]==target:
            return i
    return -1
 
def binary_search(arr,target):
    low=0
    high=len(arr)-1
 
    while low<=high:
        mid=(low+high)//2
        if arr[mid]==target:
            return mid
        elif arr[mid]<target:
            low=mid+1
        else:
            high=mid-1
    return-1
 
 
numbers =[10,20,30,40,50,60,70]
 
target=50
 
result1=binary_search(numbers,target)
 
result2=linear_search(numbers,target)
 
if ((result1!=-1) and (result2!=-1)):
    if(result1!=-1):
        print("element found at index:",result1)
    else:
         print("element found at index:",result2)
else:
    print("Element not found")
